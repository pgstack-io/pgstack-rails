# frozen_string_literal: true

RSpec.describe PgStack::ChangeQueryHelpers do
  after { PgStackChange.delete_all }

  describe '#diff' do
    it 'returns the diff between before and after' do
      change = PgStackChange.new(before: { name: 'Alice' }, after: { name: 'Bob' })
      expect(change.diff).to eq({ 'name' => ['Alice', 'Bob'] })
    end
  end

  describe '.created' do
    it 'returns changes with CREATE operation' do
      change = PgStackChange.create!(operation: 'CREATE')
      expect(PgStackChange.created).to include(change)
    end
  end

  describe '.asc' do
    it 'returns changes in ascending order' do
      change1 = PgStackChange.create!(committed_at: Time.current)
      change2 = PgStackChange.create!(committed_at: 1.day.ago)
      expect(PgStackChange.asc).to eq([change2, change1])
    end
  end
end
