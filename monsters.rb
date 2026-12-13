require 'json'

# The Dor Un Avathar (Amtgard's monster book), generated from the mORK
# ruleset by ruleset/scripts/export_easygard_monsters.py into monsters.json.
class Monsters
  def initialize()
    json = File.read('monsters.json')
    @book = JSON.parse(json)
  end

  def book()
    return @book
  end

  def version()
    return @book['version']
  end

  def tiers()
    return @book['tiers']
  end

  def tierName(tier)
    t = @book['tiers'].find { |x| x['tier'] == tier }
    return t ? t['name'] : "Tier #{tier}"
  end

  def monsters()
    return @book['monsters']
  end

  def monster(key)
    return @book['monsters'].find { |m| m['key'] == key }
  end

  def byTier(tier)
    return @book['monsters'].select { |m| m['tier'] == tier }
  end

  def abilities()
    return @book['abilities']
  end

  def items()
    return @book['items']
  end

  def templates()
    return @book['templates']
  end

  def chapters()
    return @book['chapters']
  end
end
