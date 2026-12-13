require 'json'

# The Rules of Play's Magic Items chapter, generated from the mORK ruleset by
# ruleset/scripts/export_easygard_monsters.py into magic-items.json.
class MagicItems
  def initialize()
    json = File.read('magic-items.json')
    @data = JSON.parse(json)
  end

  def printing()
    return @data['printing']
  end

  def entries()
    return @data['entries']
  end

  def items()
    return @data['items']
  end
end
