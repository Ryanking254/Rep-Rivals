class RankUtils {
  static String getEmblemPath(String rank) {
    switch (rank.toLowerCase()) {
      case 'grappler':
        return 'assets/emblems/grappler.png';
      case 'brawler':
        return 'assets/emblems/brawler.png';
      case 'enforcer':
        return 'assets/emblems/enforcer.png';
      case 'bruiser':
        return 'assets/emblems/bruiser.png';
      case 'titan':
        return 'assets/emblems/titan.png';
      case 'warlord':
        return 'assets/emblems/warlord.png';
      case 'colossus':
        return 'assets/emblems/colossus.png';
      default:
        return 'assets/emblems/grappler.png';
    }
  }
}