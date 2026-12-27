# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'rbconfig'

describe 'script/check-approval' do
  let(:script) { File.expand_path('../script/check-approval', __dir__) }

  it 'prints how to use it when no license is given' do
    output, status = Open3.capture2e(RbConfig.ruby, script)

    expect(status).to_not be_success
    expect(output).to include('Usage: script/check-approval [SPDX LICENSE ID]')
    expect(output).to_not include('frozen_string_literal')
  end

  it 'prints the approval table for a license' do
    output, status = Open3.capture2e(RbConfig.ruby, script, 'MIT')

    expect(status).to be_success, output
    expect(output).to match(/SPDX Name\s+\|.*MIT License/)
    expect(output).to match(/OSI approved\s+\|.*Yes/)
    expect(output).to match(/Current license\s+\|.*Yes/)
    expect(output).to match(/Eligible\s+\|.*No/)
  end
end
