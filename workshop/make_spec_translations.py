#!/usr/bin/env python3
"""Writes the short Workshop descriptions for the ten languages other than English.
english.bbcode holds the full description and is maintained by hand."""
import pathlib

OUT = pathlib.Path(__file__).with_name("spec")
A = "https://steamcommunity.com/sharedfiles/filedetails/?id=3601932088"
B = "https://steamcommunity.com/sharedfiles/filedetails/?id=3600651486"
C = "https://steamcommunity.com/sharedfiles/filedetails/?id=3735286705"
LA, LB, LC = f"[url={A}]fast unified japan[/url]", f"[url={B}]Early Sengoku Jidai[/url]", f"[url={C}]fast unified japan[/url]"

# Workshop ID of this mod. Set it after the first upload to link to the English description.
OWN_ID = None

T = {}
T["german"] = dict(
 credit=f'Eine Fortführung von {LA} und {LB} von yositako (beide zuletzt im November 2025 aktualisiert), neu aufgebaut für [b]Europa Universalis V 1.4[/b]. Eigenständig: Die Originale werden nicht benötigt.',
 inspired=f'Die Auswahl zu den Verteidigungsgebäuden nach der Annexion wurde vom Ereignis zum Abriss der Einpfählungen in {LC} angeregt, der Aktualisierung von Rizia für 1.2.',
 intro='Fügt dem Fenster des Japanischen Shogunats zwei Schaltflächen hinzu.',
 sengoku_h='Die Sengoku Jidai herbeiführen',
 sengoku='Startet die Sengoku Jidai, ohne auf das Startjahr oder andere Bedingungen zu warten.',
 annex_h='Alle Daimios annektieren',
 annex='Einigt Japan. Handelt ein nicht kaiserliches Land, bleibt ein Kaiserhof bestehen, und Sie wählen, ob Sie das Shogunat behalten oder auflösen. Auch über die durch Annexion gewonnenen Verteidigungsgebäude entscheiden Sie.',
 notes_h='Hinweise',
 notes=[
  'Läuft die Namboku-chō Jidai, kommt zuerst deren Abschlussereignis. Wählen Sie die Option und lassen Sie die Zeit laufen; dann folgt die Annexion.',
  'Schließen Sie das Fenster des Japanischen Shogunats, bevor Sie im Ereignis „Das Ende der Sengoku Jidai“ eine Option wählen.',
  'Aktivieren Sie die beiden Original-Mods nicht zusammen mit diesem.',
  'Nicht im Mehrspielermodus getestet.',
 ],
 see_english='Ausführliche Informationen finden Sie in der englischen Beschreibung.')
T["spanish"] = dict(
 credit=f'Continuación de {LA} y {LB}, de yositako (ambos actualizados por última vez en noviembre de 2025), reconstruida para [b]Europa Universalis V 1.4[/b]. Es independiente: no se necesitan los originales.',
 inspired=f'La elección sobre los edificios defensivos tras la anexión se inspiró en el acontecimiento de limpieza de empalizadas de {LC}, la actualización de Rizia para 1.2.',
 intro='Añade dos botones a la pantalla del Sogunato japonés.',
 sengoku_h='Provocar la Sengoku Jidai',
 sengoku='Inicia la Sengoku Jidai sin esperar al año de inicio ni a otras condiciones.',
 annex_h='Anexar a todos los daimio',
 annex='Unifica Japón. Si lo usa un país no imperial, sobrevive una corte imperial y eliges si mantener o disolver el sogunato. También decides qué hacer con los edificios defensivos obtenidos en la anexión.',
 notes_h='Notas',
 notes=[
  'Durante el Nanbokuchō Jidai, primero se produce su acontecimiento final. Elige la opción y deja pasar el tiempo; después llega la anexión.',
  'Cierra la pantalla del Sogunato japonés antes de elegir la opción del acontecimiento «El fin de la Sengoku Jidai».',
  'No actives los dos mods originales junto con este.',
  'No probado en multijugador.',
 ],
 see_english='Consulta la descripción en inglés para más detalles.')
T["french"] = dict(
 credit=f"Suite de {LA} et {LB} par yositako (mis à jour pour la dernière fois en novembre 2025), reconstruite pour [b]Europa Universalis V 1.4[/b]. Autonome : les mods d'origine ne sont pas nécessaires.",
 inspired=f"Le choix concernant les bâtiments défensifs après l'annexion est inspiré de l'événement de nettoyage des palissades de {LC}, la mise à jour de Rizia pour la 1.2.",
 intro="Ajoute deux boutons à l'écran du Shogunat japonais.",
 sengoku_h="Déclencher l'Époque Sengoku",
 sengoku="Déclenche l'époque Sengoku sans attendre l'année de début ni les autres conditions.",
 annex_h='Annexer tous les daimyōs',
 annex="Unifie le Japon. Si un pays non impérial l'utilise, une cour impériale subsiste et vous choisissez de conserver ou de dissoudre le shogunat. Vous décidez aussi du sort des bâtiments défensifs acquis par l'annexion.",
 notes_h='Remarques',
 notes=[
  "Pendant l'époque Nanboku-chō, son évènement de fin survient d'abord. Choisissez l'option et laissez passer le temps ; l'annexion suit alors.",
  "Fermez l'écran du Shogunat japonais avant de choisir l'option de l'évènement « La fin de l'ère Sengoku ».",
  "N'activez pas les deux mods d'origine avec celui-ci.",
  'Non testé en multijoueur.',
 ],
 see_english='Consultez la description en anglais pour plus de détails.')
T["japanese"] = dict(
 credit=f'yositako さんの {LA} と {LB} を元に、[b]Europa Universalis V 1.4[/b] 向けに作り直した MOD です。単体で動作し、元の MOD は不要です。',
 inspired=f'併合後に防衛建造物の扱いを選ぶ仕組みは、Rizia さんの 1.2 対応版 {LC} に着想を得ています。',
 intro='日本の幕府の画面に、ボタンを2つ追加します。',
 sengoku_h='戦国時代を到来させる',
 sengoku='開始年などの条件を待たずに、戦国時代を始めます。',
 annex_h='全大名を併合',
 annex='日本を統一します。皇室以外が実行すると朝廷が1つ残り、幕府を続けるか解散するかを選べます。併合で得た防衛建造物の扱いも選べます。',
 notes_h='注意',
 notes=[
  '南北朝時代の進行中は、まず南北朝の終了イベントが起こります。選択肢を選んで日付を進めると、併合されます。',
  '「戦国時代の終わり」の選択肢を押す前に、日本の幕府の画面を閉じてください。',
  '元の2つの MOD とは併用しないでください。',
  'マルチプレイは未確認です。',
 ],
 see_english='詳しい説明は英語版をご覧ください。')
T["korean"] = dict(
 credit=f'yositako 님의 {LA}와 {LB}(둘 다 2025년 11월에 마지막 업데이트)를 이어받아 [b]Europa Universalis V 1.4[/b]용으로 다시 만든 모드입니다. 단독으로 작동하며 원본 모드는 필요 없습니다.',
 inspired=f'합병 후 방어 건물의 처리를 고르는 기능은 Rizia 님의 1.2 대응판 {LC}에 있는 방책 정리 이벤트에서 착안했습니다.',
 intro='일본 막부 화면에 버튼 두 개를 추가합니다.',
 sengoku_h='전국 시대 시작',
 sengoku='시작 연도 등의 조건을 기다리지 않고 전국 시대를 시작합니다.',
 annex_h='모든 다이묘 합병',
 annex='일본을 통일합니다. 황가가 아닌 국가가 사용하면 조정 하나가 남으며, 막부를 유지할지 해체할지 고를 수 있습니다. 합병으로 얻은 방어 건물의 처리도 고를 수 있습니다.',
 notes_h='주의',
 notes=[
  '남북조 시대 중에는 먼저 남북조 시대의 결말 이벤트가 발생합니다. 선택지를 고르고 시간을 흐르게 하면 합병됩니다.',
  "'전국 시대의 결말' 이벤트의 선택지를 고르기 전에 일본 막부 화면을 닫으세요.",
  '원본 모드 두 개와 함께 사용하지 마세요.',
  '멀티플레이는 테스트하지 않았습니다.',
 ],
 see_english='자세한 설명은 영어 설명을 참고하세요.')
T["polish"] = dict(
 credit=f'Kontynuacja modów {LA} i {LB} autorstwa yositako (oba ostatnio aktualizowane w listopadzie 2025), zbudowana na nowo dla [b]Europa Universalis V 1.4[/b]. Działa samodzielnie: oryginały nie są potrzebne.',
 inspired=f'Pomysł wyboru, co zrobić z budowlami obronnymi po aneksji, zaczerpnięto z wydarzenia porządkującego palisady w {LC}, aktualizacji Rizia dla 1.2.',
 intro='Dodaje dwa przyciski na ekranie Siogunatu japońskiego.',
 sengoku_h='Rozpocznij Sengoku jidai',
 sengoku='Rozpoczyna Sengoku jidai bez czekania na rok rozpoczęcia i inne warunki.',
 annex_h='Anektuj wszystkich daimyo',
 annex='Jednoczy Japonię. Gdy używa go państwo inne niż cesarskie, zostaje jeden dwór cesarski, a ty wybierasz, czy zachować siogunat, czy go rozwiązać. Decydujesz też o budowlach obronnych zdobytych dzięki aneksji.',
 notes_h='Uwagi',
 notes=[
  'Gdy trwa Nanboku-chō jidai, najpierw zachodzi wydarzenie kończące ten okres. Wybierz opcję i pozwól, by upłynął czas; potem nastąpi aneksja.',
  'Zamknij ekran Siogunatu japońskiego, zanim wybierzesz opcję w wydarzeniu „Koniec okresu Sengoku Jidai”.',
  'Nie włączaj obu oryginalnych modów razem z tym.',
  'Nie testowano w trybie wieloosobowym.',
 ],
 see_english='Szczegóły znajdziesz w opisie po angielsku.')
T["braz_por"] = dict(
 credit=f'Continuação de {LA} e {LB}, de yositako (ambos atualizados pela última vez em novembro de 2025), refeita para o [b]Europa Universalis V 1.4[/b]. Funciona sozinha: os originais não são necessários.',
 inspired=f'A escolha sobre as edificações defensivas após a anexação foi inspirada no evento de limpeza de paliçadas de {LC}, a atualização de Rizia para a 1.2.',
 intro='Adiciona dois botões à tela do Xogunato Japonês.',
 sengoku_h='Dar início ao Sengoku Jidai',
 sengoku='Inicia o Sengoku Jidai sem esperar o ano inicial nem outras condições.',
 annex_h='Anexar todos os daimiôs',
 annex='Unifica o Japão. Se um país não imperial o usar, uma corte imperial sobrevive e você escolhe manter ou dissolver o xogunato. Você também decide o destino das edificações defensivas obtidas com a anexação.',
 notes_h='Observações',
 notes=[
  'Durante o Nanboku-chō Jidai, primeiro ocorre o evento de encerramento. Escolha a opção e deixe o tempo passar; então vem a anexação.',
  'Feche a tela do Xogunato Japonês antes de escolher a opção do evento “O Fim do Sengoku Jidai”.',
  'Não ative os dois mods originais junto com este.',
  'Não testado no multijogador.',
 ],
 see_english='Consulte a descrição em inglês para mais detalhes.')
T["russian"] = dict(
 credit=f'Продолжение модов {LA} и {LB} автора yositako (оба обновлялись в последний раз в ноябре 2025 года), заново собранное для [b]Europa Universalis V 1.4[/b]. Оригиналы не нужны.',
 inspired=f'Идея выбора, что делать с оборонительными сооружениями после присоединения, взята из события по сносу укреплений в {LC} — обновлении от Rizia для версии 1.2.',
 intro='Добавляет две кнопки на экран Японского сёгуната.',
 sengoku_h='Начать период Сэнгоку',
 sengoku='Начинает период Сэнгоку, не дожидаясь года начала и других условий.',
 annex_h='Присоединить всех даймё',
 annex='Объединяет Японию. Если кнопку использует неимператорская держава, один императорский двор сохраняется, а вы выбираете, сохранить сёгунат или распустить его. Вы также решаете судьбу оборонительных сооружений, полученных при присоединении.',
 notes_h='Примечания',
 notes=[
  'В период Намбокутё сначала происходит событие о его окончании. Выберите вариант и дайте пройти времени — затем последует присоединение.',
  'Закройте экран Японского сёгуната, прежде чем выбрать вариант в событии «Окончание периода Сэнгоку».',
  'Не включайте два оригинальных мода вместе с этим.',
  'В сетевой игре не проверялось.',
 ],
 see_english='Подробности — в описании на английском.')
T["turkish"] = dict(
 credit=f"yositako'nun {LA} ve {LB} modlarının (ikisi de en son Kasım 2025'te güncellendi) devamı; [b]Europa Universalis V 1.4[/b] için yeniden yapıldı. Tek başına çalışır: özgün modlar gerekmez.",
 inspired=f"İlhaktan sonra savunma yapılarına ne olacağını seçme fikri, Rizia'nın 1.2 güncellemesi olan {LC} içindeki şarampol temizleme olayından esinlenmiştir.",
 intro='Japon Şogunluğu ekranına iki düğme ekler.',
 sengoku_h="Sengoku Dönemi'ni başlat",
 sengoku="Başlangıç yılını ve diğer koşulları beklemeden Sengoku Dönemi'ni başlatır.",
 annex_h='Tüm daimyōları ilhak et',
 annex="Japonya'yı birleştirir. İmparatorluk ailesi olmayan bir ülke kullanırsa bir imparatorluk sarayı varlığını sürdürür ve şogunluğu sürdürmeyi veya feshetmeyi seçersiniz. İlhakla gelen savunma yapılarına ne olacağına da siz karar verirsiniz.",
 notes_h='Notlar',
 notes=[
  'Nanbokuchō Dönemi sürerken önce bu dönemin bitiş olayı gerçekleşir. Seçeneği seçip zamanın geçmesine izin verin; ardından ilhak gelir.',
  "“Sengoku Dönemi'nin Sonu” olayındaki seçeneği seçmeden önce Japon Şogunluğu ekranını kapatın.",
  'İki özgün modu bu modla birlikte etkinleştirmeyin.',
  'Çok oyunculu modda test edilmedi.',
 ],
 see_english='Ayrıntılar için İngilizce açıklamaya bakın.')
T["simp_chinese"] = dict(
 credit=f'本模组承接 yositako 的 {LA} 与 {LB}（两者最后更新均在2025年11月），并为 [b]Europa Universalis V 1.4[/b] 重新制作。可独立运行，无需原模组。',
 inspired=f'吞并后选择如何处置防御建筑的设计，灵感来自 Rizia 的 1.2 版本更新 {LC} 中的栅栏清理事件。',
 intro='在日本幕府界面添加两个按钮。',
 sengoku_h='开启战国时代',
 sengoku='无需等待起始年份等条件，直接开启战国时代。',
 annex_h='吞并所有大名',
 annex='统一日本。非皇室国家使用时会保留一个朝廷，并可选择保留或解散幕府。还可以选择如何处置吞并所得的防御建筑。',
 notes_h='注意',
 notes=[
  '南北朝时代进行期间，会先发生该时代的终结事件。选择选项并让时间流逝后，才会进行吞并。',
  '在选择事件“战国时代的终结”的选项之前，请先关闭日本幕府界面。',
  '请勿将两个原模组与本模组同时启用。',
  '未在多人游戏中测试。',
 ],
 see_english='详细说明请参阅英文版。')

# French puts a space before the colon; Chinese uses a full-width one.
COLON = {T["french"]["sengoku_h"]: " : ", T["simp_chinese"]["sengoku_h"]: "："}

def build(d):
    def block(items):
        return "[list]\n" + "".join(f"[*]{i}\n" for i in items) + "[/list]\n"
    see = d["see_english"]
    if OWN_ID:
        see = f"[url=https://steamcommunity.com/sharedfiles/filedetails/?id={OWN_ID}&l=english]{see}[/url]"
    colon = COLON.get(d["sengoku_h"], ": ")
    return "\n".join([
        d["credit"] + "\n" + d["inspired"] + "\n",
        d["intro"] + "\n" + block([f"[b]{d['sengoku_h']}[/b]{colon}{d['sengoku']}", f"[b]{d['annex_h']}[/b]{colon}{d['annex']}"]),
        f"[h2]{d['notes_h']}[/h2]\n" + block(d["notes"]),
        see + "\n",
    ])

for name, d in T.items():
    (OUT / f"{name}.bbcode").write_text(build(d), encoding="utf-8")
