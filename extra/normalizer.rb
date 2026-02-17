require 'json'
require 'logstash/event'
################################################## alphabet normalizer
def alphanumeric_replacer(text, lang)
  text = text.gsub(/[آأإاٱٲٳݳݴﭐﭑﺁﺂﺃﺄﺇﺈﺍﺎﱝﲐﴼﴽٵ𞸀]/, 'ا')
  text = text.gsub(/[بڀݐݑݒݓݔݕݖࢠࢡࢶﭚﭛﭜﭝﺏﺐﺑﺒٮٻﭒﭓﭔﭕ𞸡𞸜𞸁]/, 'ب')
  text = text.gsub(/[پࢷﭖﭗﭘﭙ]/, 'پ')
  text = text.gsub(/[تټٽٿࢸﭢﭣﭤﭥﺕﺖﺗﺘٹﭞﭟﭠﭡﭦﭧﭨﭩٺ𞸵𞸕]/, 'ت')
  text = text.gsub(/[ثﺙﺚﺛﺜ𞸶𞸖]/, 'ث')
  text = text.gsub(/[جࢢﺝﺞﺟﺠ𞸢𞸂]/, 'ج')
  text = text.gsub(/[چڇڿﭺﭻﭼﭽﭾﭿﮀﮁ]/, 'چ')
  text = text.gsub(/[حځڂڅݗݘݮݯݲݼﺡﺢﺣﺤڃﭶﭷﭸﭹڄﭲﭳﭴﭵ𞸧𞸇]/, 'ح')
  text = text.gsub(/[خﺥﺦﺧﺨ𞸷𞸗]/, 'خ')
  text = text.gsub(/[دډڊڋڏڌﮄﮅڐڍﮂﮃڎﮆﮇڈۮݙݚࢮﺩﺪ𞸃ﮈﮉ]/, 'د')
  text = text.gsub(/[ذﺫﺬ𞸘]/, 'ذ')
  text = text.gsub(/[رڒړڔڕږڗڙۯݛݫݬڑݱࢪࢹﺭﺮﮌﮍ𞸓]/, 'ر')
  text = text.gsub(/[زࢲﺯﺰ𞸆]/, 'ز')
  text = text.gsub(/[ژﮊﮋ]/, 'ژ')
  text = text.gsub(/[سښڛڜݜݭݰݽݾﺱﺲﺳﺴ𞸎𞸮]/, 'س')
  text = text.gsub(/[شۺﺵﺶﺷﺸ𞸴𞸔]/, 'ش')
  text = text.gsub(/[صڝڞࢯﺹﺺﺻﺼ𞸱𞸑]/, 'ص')
  text = text.gsub(/[ضۻﺽﺾﺿﻀ𞸹𞸙]/, 'ض')
  text = text.gsub(/[طڟﻁﻂﻃﻄࢣ𞸈]/, 'ط')
  text = text.gsub(/[ظﻅﻆﻇﻈ𞸚]/, 'ظ')
  text = text.gsub(/[عڠݝݞݟࢳﻉﻊﻋﻌ𞸯𞸏]/, 'ع')
  text = text.gsub(/[غۼﻍﻎﻏﻐ𞸻𞸛]/, 'غ')
  text = text.gsub(/[فڢڣڥݠݡࢤﻑﻒﻓﻔﭮﭯﭰﭱڤﭪﭫﭬﭭڦڡ𞸰𞸞𞸐ࢻ]/, 'ف')
  text = text.gsub(/[قڧڨࢥﻕﻖﻗﻘ𞸲ٯ𞸟𞸒ࢼ]/, 'ق')
  text = text.gsub(/[گڰڲڴࢰﮒﮓﮔﮕڱﮚڳﮖﮗﮘﮙﮛﮜﮝ]/, 'گ')
  text = text.gsub(/[لڵڶڷڸݪࢦﻝﻞﻟﻠ𞸫𞸋]/, 'ل')
  text = text.gsub(/[مݥݦࢧﻡﻢﻣﻤ𞸬𞸌۾]/, 'م')
  text = text.gsub(/[نڹںڼڽݧݨݩﮞﮟﻥﻦﻧﻨڻﮠﮡﮢﮣ𞸝ࢽ𞸍𞸭]/, 'ن')
  text = text.gsub(/[وۄۊۏݸݹࢫﻭﻮﯙۆﯚۋ𞸅ۅﯠﯡۇﯗﯘۈﯛﯜۉﯢۥﯣࢱﯞﯟ]/, 'و')
  text = text.gsub(/[هھۀہۂۿﮤﮥەﮦﮧﮨﮩﮪﮫﮬﮭﻩﻪ𞸤ﻫﻬ]/, 'ه')
  text = text.gsub(/[ةۃﺓﺔ]/, 'ه')
  text = text.gsub(/[ئﺉﺊﺋﺌࢨﮱۓﮰ]/, 'ئ')
  text = text.gsub(/[ىﻯﻰؽؾؿیݵݶݷﯼﻴﯽيﻲﯾﯿﻱﻳێۑےݺݻࢩࢺﮮﮯٸؠۍې𞸩ﯤﯥﯦﯧ𞸉ࢬﯨﯩ]/, 'ی')
  text = text.gsub(/[ءﺀ۽]/, 'ء')

  if lang == 'ar'
    text = text.gsub(/[كګڬڮݿࢴﻙﻚﻛﻜػؼکݢݣݤﮎﮏﮐﮑڪ𞸊ﯓﯔﯕ𞸪ﯖڭ]/, 'ك')
    text = text.gsub(/[ؤﺅﺆٶٷﯝ]/, 'ؤ')
  else
    text = text.gsub(/[كګڬڮݿࢴﻙﻚﻛﻜػؼکݢݣݤﮎﮏﮐﮑڪ𞸊ﯓﯔﯕ𞸪ﯖڭ]/, 'ک')
    text = text.gsub(/[ؤﺅﺆٶٷﯝ]/, 'و')

  end

  text = text.gsub(/[٠۰߀०০੦૦୦௦౦౸೦൦෦๐໐༠၀႐០᠐᥆᧐᪀᪐᭐᮰᱀᱐⓪⓿꘠꣐꣠꤀꧐꧰꩐꯰０𐒠𐴰𑁦𑃰𑄶𑇐𑋰𑍦𑑐𑓐𑙐𑛀𑜰𑣠𑱐𑵐𑶠𖩠𖭐𖺀𝟎𝟘𝟢𝟬𝟶𞅀𞋰𞥐🄀🄁🄋🄌]/, '0')
  text = text.gsub(/[١۱߁१১੧૧୧௧౧౹౼೧൧෧๑໑༡၁႑፩១᠑᥇᧑᧚᪁᪑᭑᮱᱁᱑①⑴⒈⓵❶➀➊꘡꣑꣡꤁꧑꧱꩑꯱１𐋡𐒡𐩀𐴱𐹠𑁧𑃱𑄷𑇑𑇡𑋱𑍧𑑑𑓑𑙑𑛁𑜱𑣡𑱑𑵑𑶡𖩡𖭑𖺁𖺔𝍠𝍩𝟏𝟙𝟣𝟭𝟷𞅁𞋱𞣇𞥑🄂]/, '1')
  text = text.gsub(/[٢۲ݳݵݸݺ߂२২੨૨୨௨౨౺౽೨൨෨๒໒༢၂႒፪២᠒᥈᧒᪂᪒᭒᮲᱂᱒↊②⑵⒉⓶❷➁➋꘢꣒꣢꤂꧒꧲꩒꯲２𐋢𐒢𐩁𐴲𐹡𑁨𑃲𑄸𑇒𑇢𑋲𑍨𑑒𑓒𑙒𑛂𑜲𑣢𑱒𑵒𑶢𖩢𖭒𖺂𖺕𝍡𝍪𝟐𝟚𝟤𝟮𝟸𞅂𞋲𞣈𞥒🄃]/, '2')
  text = text.gsub(/[٣۳ݴݶݹݻ߃३৩੩૩୩௩౩౻౾೩൩෩๓໓༣၃႓፫៣᠓᥉᧓᪃᪓᭓᮳᱃᱓↋③⑶⒊⓷❸➂➌꘣꣓꣣꤃꧓꧳꩓꯳３𐋣𐒣𐩂𐴳𐹢𑁩𑃳𑄹𑇓𑇣𑋳𑍩𑑓𑓓𑙓𑛃𑜳𑣣𑱓𑵓𑶣𖩣𖭓𖺃𖺖𝍢𝍫𝟑𝟛𝟥𝟯𝟹𞅃𞋳𞣉𞥓🄄]/, '3')
  text = text.gsub(/[٤۴ݷݼݽ߄४৪੪૪୪௪౪೪൪෪๔໔༤၄႔፬៤᠔᥊᧔᪄᪔᭔᮴᱄᱔④⑷⒋⓸❹➃➍꘤꣔꣤꤄꧔꧴꩔꯴４𐋤𐒤𐩃𐴴𐹣𑁪𑃴𑄺𑇔𑇤𑋴𑍪𑑔𑓔𑙔𑛄𑜴𑣤𑱔𑵔𑶤𖩤𖭔𖺄𝍣𝍬𝟒𝟜𝟦𝟰𝟺𞅄𞋴𞣊𞥔🄅]/, '4')
  text = text.gsub(/[٥۵߅५৫੫૫୫௫౫೫൫෫๕໕༥၅႕፭៥᠕᥋᧕᪅᪕᭕᮵᱅᱕⑤⑸⒌⓹❺➄➎꘥꣕꣥꤅꧕꧵꩕꯵５𐋥𐒥𐴵𐹤𑁫𑃵𑄻𑇕𑇥𑋵𑍫𑑕𑓕𑙕𑛅𑜵𑣥𑱕𑵕𑶥𖩥𖭕𖺅𝍤𝍭𝟓𝟝𝟧𝟱𝟻𞅅𞋵𞣋𞥕🄆]/, '5')
  text = text.gsub(/[٦۶߆६৬੬૬୬௬౬೬൬෬๖໖༦၆႖፮៦᠖᥌᧖᪆᪖᭖᮶᱆᱖⑥⑹⒍⓺❻➅➏꘦꣖꣦꤆꧖꧶꩖꯶６𐋦𐒦𐴶𐹥𑁬𑃶𑄼𑇖𑇦𑋶𑍬𑑖𑓖𑙖𑛆𑜶𑣦𑱖𑵖𑶦𖩦𖭖𖺆𝍥𝍮𝟔𝟞𝟨𝟲𝟼𞅆𞋶𞣌𞥖🄇]/, '6')
  text = text.gsub(/[٧۷߇७৭੭૭୭௭౭೭൭෭๗໗༧၇႗፯៧᠗᥍᧗᪇᪗᭗᮷᱇᱗⑦⑺⒎⓻❼➆➐꘧꣗꣧꤇꧗꧷꩗꯷７𐋧𐒧𐴷𐹦𑁭𑃷𑄽𑇗𑇧𑋷𑑗𑓗𑙗𑛇𑜷𑣧𑱗𑵗𑶧𖩧𖭗𖺇𝍦𝍯𝟕𝟟𝟩𝟳𝟽𞅇𞋷𞣍𞥗🄈]/, '7')
  text = text.gsub(/[٨۸߈८৮੮૮୮௮౮೮൮෮๘໘༨၈႘፰៨᠘᥎᧘᪈᪘᭘᮸᱈᱘⑧⑻⒏⓼❽➇➑꘨꣘꣨꤈꧘꧸꩘꯸８𐋨𐒨𐴸𐹧𑁮𑃸𑄾𑇘𑇨𑋸𑑘𑓘𑙘𑛈𑜸𑣨𑱘𑵘𑶨𖩨𖭘𖺈𝍧𝍰𝟖𝟠𝟪𝟴𝟾𞅈𞋸𞣎𞥘🄉]/, '8')
  text = text.gsub(/[٩۹߉९৯੯૯୯௯౯೯൯෯๙໙༩၉႙፱៩᠙᥏᧙᪉᪙᭙᮹᱉᱙⑨⑼⒐⓽❾➈➒꘩꣙꣩꤉꧙꧹꩙꯹９𐋩𐒩𐴹𐹨𑁯𑃹𑄿𑇙𑇩𑋹𑑙𑓙𑙙𑛉𑜹𑣩𑱙𑵙𑶩𖩩𖭙𖺉𝍨𝍱𝟗𝟡𝟫𝟵𝯿𞅉𞋹𞣏𞥙🄊]/, '9')
end

################################################## replacements like numbers, special characters, punctuations and...
def special_character_replacer(text, lang)
  text = text.gsub(/[ﱃﲆﻵﻶﻷﻸﻹﻺﻻﻼ]/, 'لا') ## Arabic Ligature Lam

  map = {
    '&zwnj;' => "\u200c",
    'ﷲ' => 'لله',
    '﷼' => 'ریال',
    '𞹡' => 'با',
    '𞹼' => 'با',
    '𞹵' => 'تا',
    '𞹶' => 'ثا',
    '𞹢' => 'جا',
    '𞹧' => 'حا',
    '𞹷' => 'خا',
    '𞹮' => 'سا',
    '𞹴' => 'شا',
    '𞹱' => 'صا',
    '𞹹' => 'ضا',
    '𞹨' => 'طا',
    '𞹺' => 'ظا',
    '𞹯' => 'عا',
    '𞹻' => 'غا',
    '𞹰' => 'فا',
    '𞹾' => 'فا',
    '𞹲' => 'قا',
    '𞹪' => 'کا',
    '𞹬' => 'ما',
    '𞹭' => 'نا',
    '𞹤' => 'ها',
    '𞹩' => 'یا',
  }

  text = text.gsub(join_regexp(map), map)

  text = text.gsub(/[\u2000-\u200f]+/, "\u200c")

  if lang == 'ar'
    text = text.gsub('ءا ', 'ء ')
    text = text.gsub(/ء([^\s])/, 'ئ\1')
  else
    map = {
      'ئی' => 'یی',
      'وو' => 'و',
      '٫' => '.',
    }
    text = text.gsub(join_regexp(map), map)
  end

  text
end

################################################## remove
def bad_character_remover(text)
  text = text.gsub(/[\u0610-\u061a\u063b-\u0640\u064b-\u065f\u06d0-\u06ef\u08d0-\u08ff\ufbb2-\ufbc1\ufe70-\ufe7f\ufcf2-\ufcf4]/, '') ## remove erab and persian underscore and other arabian character
  text = text.gsub(/[\u0674\u08ad]/, '') ## Arabic Letter High Hamza & Arabic Letter Low Alef
end

################################################## space normalizer
def space_normalizer(text)
  text = text.squeeze("\u200c")
  text = text.gsub(/(\s)\u200c/, "\\1")
  text = text.gsub(/\u200c(\s)/, "\\1")
  text.squeeze(' ')
end

################################################## word normalizer
def word_normalizer(text, lang)
  text.split("\n").map { |line|

    line.gsub(/#([^#\s]+)/, ' #\1 ').split(' ').map { |word|

      ## condition for hash-tag and mention
      if word[0, 1] != '#' && word[0, 1] != '@'

        ## convert semi-space to space if the word is too big
        if word.length > 34
          word = word.gsub("\u200c", ' ')
        end

        ## Separate Persian words from other characters
        word = word.gsub(/([\u200cابپتثجچحخدذرزژسشصضطظعغفقکكگلمنوؤهةیيئء]+)/, ' \1 ')
      end

      word.strip
    }.join(' ')
  }.join("\n")
end

################################################## left semi space normalizing
def left_semi_space_normalizer(text, lang)
  if lang == 'fa'
    map = {
      ' برمی ' => ' برمی' + "\u200c",
      ' برنمی ' => ' برنمی' + "\u200c",
      ' می ' => ' می' + "\u200c",
      ' نمی ' => ' نمی' + "\u200c"
    }
  else
    return text
  end

  text.gsub(join_regexp(map), map)
end

################################################## right semi space normalizing
def right_semi_space_normalizer(text, lang)
  if lang == 'fa'
    map = {
      ' اموز ' => "\u200c" + 'اموز ',
      ' پرستانه ' => "\u200c" + 'پرستانه ',
      ' اندوز ' => "\u200c" + 'اندوز ',
      ' الات ' => "\u200c" + 'الات ',
      ' افشان ' => "\u200c" + 'افشان ',
      ' السادات ' => "\u200c" + 'السادات ',
      ' انداز ' => "\u200c" + 'انداز ',
      ' اندیش ' => "\u200c" + 'اندیش ',
      ' پرستان ' => "\u200c" + 'پرستان ',
      ' بان ' => "\u200c" + 'بان ',
      ' پذیر ' => "\u200c" + 'پذیر ',
      ' پراکنی ' => "\u200c" + 'پراکنی ',
      ' پرانی ' => "\u200c" + 'پرانی ',
      ' پرست ' => "\u200c" + 'پرست ',
      ' پرور ' => "\u200c" + 'پرور ',
      ' پوش ' => "\u200c" + 'پوش ',
      ' تراشی ' => "\u200c" + 'تراشی ',
      ' جات ' => "\u200c" + 'جات ',
      ' دوزی ' => "\u200c" + 'دوزی ',
      ' دهی ' => "\u200c" + 'دهی ',
      ' رسانی ' => "\u200c" + 'رسانی ',
      ' زایی ' => "\u200c" + 'زایی ',
      ' زاد ' => "\u200c" + 'زاد ',
      ' زدایی ' => "\u200c" + 'زدایی ',
      ' سازی ' => "\u200c" + 'سازی ',
      ' کوبی ' => "\u200c" + 'کوبی ',
      ' گزاری ' => "\u200c" + 'گزاری ',
      ' گذاری ' => "\u200c" + 'گذاری ',
      ' گری ' => "\u200c" + 'گری ',
      ' گزینی ' => "\u200c" + 'گزینی ',
      ' گشا ' => "\u200c" + 'گشا ',
      ' گشایی ' => "\u200c" + 'گشایی ',
      ' گوار ' => "\u200c" + 'گوار ',
      ' گیری ' => "\u200c" + 'گیری ',
      ' ناپذیر ' => "\u200c" + 'ناپذیر ',
      ' ناک ' => "\u200c" + 'ناک ',
      ' نشین ' => "\u200c" + 'نشین ',
      ' نشینی ' => "\u200c" + 'نشینی ',
      ' نگاری ' => "\u200c" + 'نگاری ',
      ' نگری ' => "\u200c" + 'نگری ',
      ' نواز ' => "\u200c" + 'نواز ',
      ' نویسی ' => "\u200c" + 'نویسی ',
      ' وار ' => "\u200c" + 'وار ',
      ' ورزی ' => "\u200c" + 'ورزی ',
      ' وند ' => "\u200c" + 'وند ',
      ' یاب ' => "\u200c" + 'یاب ',
      ' یابی ' => "\u200c" + 'یابی ',
      ' ها ' => "\u200c" + 'ها ',
      ' های ' => "\u200c" + 'های ',
      ' تری ' => "\u200c" + 'تری ',
      ' ترین ' => "\u200c" + 'ترین ',
      ' ات ' => "\u200c" + 'ات ',
      ' اش ' => "\u200c" + 'اش ',
      ' ام ' => "\u200c" + 'ام ',
      ' اند ' => "\u200c" + 'اند ',
      ' ایم ' => "\u200c" + 'ایم ',
      ' اید ' => "\u200c" + 'اید ',
      ' طلبان ' => "\u200c" + 'طلبان ',
      ' گرا ' => "\u200c" + 'گرا ',
      ' ی ' => "\u200c" + 'ی '
    }
  else
    return text
  end

  text.gsub(join_regexp(map), map)
end

################################################## special semi space normalizing
def special_semi_space_replacer(text)
  words = {
    'خامنه ای' => 'خامنه' + "\u200c" + 'ای',
    'احمدی نژاد' => 'احمدی' + "\u200c" + 'نژاد',
    'اصلاحطلب' => 'اصلاح' + "\u200c" + 'طلب',
    'اصلاح طلب' => 'اصلاح' + "\u200c" + 'طلب',
    'حجت الاسلام' => 'حجت' + "\u200c" + 'الاسلام',
    'حجه الاسلام' => 'حجه' + "\u200c" + 'الاسلام',
    'بین الملل' => 'بین' + "\u200c" + 'الملل',
    'حق الناس' => 'حق' + "\u200c" + 'الناس',
    'حب الحسین' => 'حب' + "\u200c" + 'الحسین',
    'فالو بک' => 'فالوبک',
  }

  text.gsub(join_regexp(words), words)
end

################################################## last replacements
def special_word_replacer(text)
  words = {
    '( ره )' => ' (ره) ',
    '( ع )' => ' (ع) ',
    '( ص )' => ' (ص) ',

    ' ج . ا . ا ' => ' ج.ا.ا ',
    ' 5 + 1 ' => ' 5+1 ',
  }

  text.gsub(join_regexp(words), words)
end

################################################## final normalizer
def normalizer(text, lang = 'fa', type = '')
  if text.is_a? Array
    text = text.map { |t|
      normalizer(t, lang, type)
    }
  elsif text.is_a? Hash
    text = text.map { |k, t|
      [k, normalizer(t, lang, type)]
    }.to_h
  elsif text.is_a? String
    text = " #{text.strip} ".downcase.gsub(/(\r|\\r|\\n)+/, "\n").gsub(/\n\n+/, "\n")

    text = alphanumeric_replacer(text, lang)
    text = special_character_replacer(text, lang)
    text = bad_character_remover(text)
    text = space_normalizer(text)

    if type == ''
      text = word_normalizer(text, lang)
      text = left_semi_space_normalizer(text, lang)
      text = right_semi_space_normalizer(text, lang)
      text = special_semi_space_replacer(text)
      text = special_word_replacer(text)
      text = space_normalizer(text)
    end

    text = text.strip.gsub(/\n\n+/, "\n")
  end

  text
end

################################################## helpers ##############################################
def join_regexp(map)
  Regexp.new(map.keys.map { |x| Regexp.escape(x) }.join('|'))
end

############################################## execution part ##############################################
def register(params)
  @fields = params["fields"]
  @lang = params.has_key?("lang") ? params["lang"] : 'fa'
  @type = params.has_key?("type") ? params["type"] : ''
end

def filter(event)
  event_data = event.to_hash

  @fields.split(',').each do |field_path|
    sub_fields = field_path.split(/\]\[|\[|\]/).reject(&:empty?)
    normalize_recursive(event_data, sub_fields)
  end

  updated_event = LogStash::Event.new(event_data)
  updated_event.set('@normalizer_date', Time.now.strftime("%Y-%m-%d"))
  [updated_event]

  # event.set('@normalizer_date', Time.now.strftime("%Y-%m-%d"))
  # [event]
end

def normalize_recursive(event_data, sub_fields, index = 0)
  current_field = sub_fields[index]

  # Nested field recursion normalization
  if current_field.end_with?('*')
    array_field_name = current_field.chomp('*')

    # array_field_value = event.get(array_field_name)
    array_field_value = event_data[array_field_name]

    if array_field_value.is_a?(Array)
      array_field_value.each_with_index do |array_item, item_index|
        normalize_recursive(array_item, sub_fields, index + 1)
        array_field_value[item_index] = array_item
      end
    end
  else
    # Single field and Nested field final normalization and if we have reached the last sub_field
    if index == sub_fields.length - 1
      normalized_value = normalizer(event_data[current_field], @lang, @type)
      # normalized_value = normalizer(event.get(current_field), @lang, @type)
      # event.set(current_field, normalized_value)
      event_data[current_field] = normalized_value
    else
      next_data = event_data[current_field]
      # next_data = event.get(current_field)
      if next_data
        normalize_recursive(next_data, sub_fields, index + 1)
      end
    end
  end
end
