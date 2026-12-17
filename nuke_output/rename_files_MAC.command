#!/bin/bash
# ============================================================================
#  RENAMER - "What happens when we nuke a city?"  (160 slots x 3 sec)
#
#  HOW TO USE: put this file in the folder with your Higgsfield downloads,
#  then in Terminal type:   bash rename_files_MAC.command
#
#  WHAT YOU GET: 160 files named 001.png to 160.png, one per slot.
#  Reuse slots get their own copy (e.g. 026.png is a copy of 025.png), so you
#  can select all 160 files and drag them onto the timeline in one go.
#  Each file is 3 seconds; the last one (160) only needs 1 second.
#
#  The 11 reuse slots (marked ">>> copy of" in Terminal) - add the move:
#    026  <- copy of 025   (slow zoom in on the pan)
#    068  <- copy of 067   (slow zoom in on the inflow arrows)
#    085  <- copy of 084   (slow zoom in on the burn icon)
#    091  <- copy of 090   (slow zoom in on the figure)
#    094  <- copy of 093   (slow zoom out)
#    098  <- copy of 097   (slow zoom in on the rain cloud)
#    112  <- copy of 111   (slow zoom in on the shop)
#    119  <- copy of 118   (slow pan along the line)
#    126  <- copy of 124   (slow pan along the line of patients)
#    132  <- copy of 131   (slow zoom out)
#    149  <- copy of 002   (slow zoom in on the game screen)
#
#  Note: slot 004 was generated twice; only the newer version is used here.
# ============================================================================
cd "$(dirname "$0")" || exit 1
missing=0

new(){  # slot  job-id
  for f in *"$2"*; do
    [ -e "$f" ] || continue
    mv -n "$f" "$1.${f##*.}"; echo "$1   new image"; return
  done
  if ls "$1".* >/dev/null 2>&1; then echo "$1   new image"; return; fi
  echo "$1   !!! MISSING - download job $2 from Higgsfield"; missing=$((missing+1))
}

reuse(){  # slot  source-slot  move
  if ls "$1".* >/dev/null 2>&1; then echo "$1   >>> copy of $2  (add $3)"; return; fi
  src=$(ls "$2".* 2>/dev/null | head -1)
  if [ -z "$src" ]; then echo "$1   !!! cannot copy - $2 is missing"; missing=$((missing+1)); return; fi
  cp "$src" "$1.${src##*.}"
  echo "$1   >>> copy of $2  (add $3)"
}

ref(){ for f in *"$1"*; do [ -e "$f" ] && mv -n "$f" "$2.${f##*.}"; done; }

new 001 38878efb-b881-45d9-a4ab-b16659a2afe2
new 002 16036eb2-dbf7-42f0-8694-769034a2a186
new 003 b10a432a-c6ea-4b86-b28a-a9f3b55bb771
new 004 b70d9b9c-054e-45db-96d1-47fe7c256f59
new 005 c53b050c-9408-44a9-8dde-a4b058f03588
new 006 91b63dcc-f66d-43d2-92cf-063f5cc4788c
new 007 6a0af1ce-2db3-497e-90e9-14ef059e8391
new 008 c1efc58e-6f03-4d54-b84c-b6c03b1aa88f
new 009 23ad73b7-f808-4c4a-897a-15ce2055c94d
new 010 cfa4e64e-3fdf-4e04-82fb-1233eb439370
new 011 63f34cc3-82ff-4eea-b69e-199af2633d48
new 012 b81f53d1-1ba6-4f89-825f-1975b6c872dc
new 013 9005e340-e931-49b2-b00e-444e74c39514
new 014 6b22a525-9e77-4da9-8903-947c3d2074a9
new 015 c6b69456-bdfa-4362-a284-fb386d178a84
new 016 81d56a13-ad6a-4764-94da-e401436d6517
new 017 3c89016a-c415-47dc-9ffa-4882039f5007
new 018 2b0418fa-c9d1-4a68-83e3-6efcbf880d4a
new 019 96fece9e-ff45-4ace-9cd8-8beeaca1c389
new 020 831329f5-a6af-4186-bf77-e3ecbc0b1af9
new 021 6d9725d4-7811-4473-9a27-a3c046b34214
new 022 188e44ff-04f1-4f90-bfde-51c4d4e992fd
new 023 791e5e43-3c12-4db5-89c1-4dab3f4a42ea
new 024 2e5efdc7-1617-4eaf-a7b0-2d1e1e463cbd
new 025 6fc7d7d5-fa5b-4f26-ba85-dee9881a2250
reuse 026 025 "zoom in"
new 027 ed4206a0-3c5e-4ba2-8ed7-dc5411c8fa6d
new 028 c24ffe18-4a43-4d42-b9ea-a327bc9b9148
new 029 e54c4605-fcd5-4fd1-8f16-20947a260708
new 030 44438ab3-2687-426f-9260-84367b527a56
new 031 2fa967b9-5130-41ec-b0c9-779856020ff1
new 032 4972ed2e-3423-4aa4-ae4c-9cc3064e0409
new 033 2131dd90-43b0-465f-b3ee-f003cdb88c18
new 034 bda522eb-4c10-4b81-8cad-dd90e8e2d265
new 035 01c94cf2-f632-47dc-bd01-bdf9fd522c2a
new 036 30117c09-6b10-49a8-a86f-4bd9fb368546
new 037 3234d47a-3fc7-4ca4-b3b9-be61cf5f0526
new 038 4adf24a4-1517-4516-95e4-cd426fccafd5
new 039 20be5ae7-d33e-4d1e-81bd-dd214b51cc5e
new 040 aabf891c-37ae-463f-a6cb-1e9fc1bc5e1d
new 041 c10fc6e1-5f68-4fac-aed1-c2ce95d1626c
new 042 188be76f-6ffc-4bbd-a892-55f1f30fffcc
new 043 47567f3e-d234-43a8-93bc-c17e6f631991
new 044 8e7186f5-f40e-4141-8d86-11f2a124d061
new 045 33c55322-fa3c-45c3-875b-5f8d5df9ac0a
new 046 39399545-d1a8-4be6-bec9-fa241171f8e3
new 047 ae0ad724-1b97-4624-8b59-c4b943a6d713
new 048 afa82eae-09da-43a4-b4d0-1ad41faa96c8
new 049 b6e920a6-a14a-4d81-ba6f-b076e8920f1c
new 050 aa510c0b-bf30-4528-8a3f-a65a9136477b
new 051 0d8c61d8-deec-449e-bc74-463300467081
new 052 61311620-c873-4f82-b294-88fa9c1a13a5
new 053 3ae170f5-4d17-4705-b21b-8230bf5fe59f
new 054 f9fce7b8-ec25-427f-bdb6-594ead50a811
new 055 f2c84905-05be-4970-9066-c9ec2590d3f3
new 056 f3b9a978-4b4f-4f9d-b34b-ef85887da8fe
new 057 cc021409-bd3c-4bd4-9e29-9768da9f70a7
new 058 895f854e-f939-48c9-8a4a-b96ab0806c78
new 059 877263ac-7be2-4e05-b683-f459aee2196a
new 060 c213e101-19fd-403e-8539-7804f62259dd
new 061 0568288e-db7f-4a32-976f-545b003211e8
new 062 eea01650-4b44-4f27-b447-8260591bea46
new 063 8d60922f-3c4c-4f90-acfd-5e165c4d1ec2
new 064 bf055b37-ddef-4cfb-b28f-1cee41c8647a
new 065 f2c10b03-19ec-4842-9ed1-b52ddc71d72d
new 066 595fe351-dc5b-480c-b22c-d050d79cc9d3
new 067 77b1bd0e-57d4-46bc-8abe-a74a41e18539
reuse 068 067 "zoom in"
new 069 fc9d73f7-1d24-436f-9353-aac3dfe16883
new 070 20f8a22a-854d-4159-b5db-47592c1fb6bb
new 071 b768e4a0-0066-4d4e-bbd5-05e1ee45b442
new 072 52f0cd53-109c-42d3-8002-ee5dbbe91494
new 073 47a65ce7-3193-42c5-b8a8-e541680c123a
new 074 b494cdd9-121e-4938-8fce-d4df7bda9ab1
new 075 e386a45d-5eff-4fec-9c3a-eef1a9cd7f5b
new 076 6095ab2a-ec81-4198-b076-f1cad776b94f
new 077 53a960b4-dcf8-497d-840a-161afbe7df13
new 078 b8ef9ef6-f569-436f-b821-b7926f6d790a
new 079 5aa58e4b-0684-4359-8e1d-5ed9276638b0
new 080 7fbcd1cd-0be3-42bd-85de-796448a96d10
new 081 a4321056-e4b1-4360-ad9a-c440696f77c7
new 082 11dfea0e-6f73-421c-9800-dab422bdb5d8
new 083 edb413ba-99cc-4657-ace2-c90c208e970c
new 084 c0b0035e-b4e8-44c8-83b5-f2f46178f193
reuse 085 084 "zoom in"
new 086 de560899-2790-45ce-919c-c952a449764a
new 087 b8e5f7fd-d7b3-45f6-8a4f-707cb5044890
new 088 2be748e9-0564-4118-b3b7-9e576bee3192
new 089 d04569c3-6393-4754-b459-fb60b7b00ff6
new 090 40e33b10-ecda-408b-817e-9bb21816f01e
reuse 091 090 "zoom in"
new 092 c4a73d09-8515-4149-87d0-14fdbcfafe50
new 093 b2c9c8fd-dc32-4e68-88ae-021813d14449
reuse 094 093 "zoom out"
new 095 b91ea251-614b-4076-a1fa-cf0d3459fcfe
new 096 0412c61a-3b09-4985-ade7-cbed39d7cb1a
new 097 31fc3d99-3b3f-4d95-8a81-e6a0cbe1abca
reuse 098 097 "zoom in"
new 099 45880c85-c3e8-4940-afdb-6b86c1e712cb
new 100 ccc675c6-7eb6-4a9c-9095-ce7815b931ad
new 101 87a70eac-ee78-4075-b412-cf0a367a5e84
new 102 f2cc165e-da5d-4d68-b672-ba4d00636464
new 103 4f8a066b-16e0-429c-b799-70d17bacdf6f
new 104 4c09cbd1-96a3-472a-9ce5-1cb026d9bdf4
new 105 97fc59b8-2783-49b4-952b-edc14a2d64e8
new 106 0e00d689-2792-4a25-922b-6c2034fd472b
new 107 3ef20c86-2f0b-4670-acb4-204429db36de
new 108 e690bf0f-51e3-4ad9-914f-7c2878573787
new 109 93f008b0-c2b3-4566-beff-b0081667608f
new 110 5c910564-c15a-41b4-aa30-31ef5bf5ac88
new 111 9f54a693-f30d-4779-a369-f126370c80dc
reuse 112 111 "zoom in"
new 113 de1a2b44-88cc-4f0c-89db-1957c3f4c888
new 114 84b24c20-20c3-4f06-b08b-0ecd9b1f8610
new 115 97daebd9-d267-4077-87d5-ccaab084446c
new 116 5830d913-8620-4af5-a71d-4d328867ec8b
new 117 b3d6cdde-79f1-4149-b62e-6755a5ca33fe
new 118 360a3c92-da0c-4066-bebd-054bd7b9d50f
reuse 119 118 "pan"
new 120 f2d2c880-e796-4780-89d2-5e4cdcaef733
new 121 c76f417e-589c-497b-b8aa-b33c0ee6cd2f
new 122 e446cb9d-4edf-4748-8d18-9c4561550ca3
new 123 39f867bf-76b7-491d-8b04-8e1b789e0be9
new 124 90ca5db8-ebc4-404c-b98c-35fafb14f034
new 125 fd7be982-b833-45e5-b20b-cc6082936962
reuse 126 124 "pan"
new 127 d77a4cba-9304-4dab-9ea9-47f5528d1c11
new 128 72c473b3-6cb3-42bd-9758-5fb3fff3e7a1
new 129 4eb0b410-baa0-4154-8134-27e390dbbef1
new 130 ea5c9f29-0341-47d4-9bb9-5d79f51adee2
new 131 df4853ba-98be-47a7-b3fb-089939a9ffd0
reuse 132 131 "zoom out"
new 133 f66f7ca4-23fc-41da-bdd1-2c1d8a56650f
new 134 34d203c2-0c94-4799-9636-55ed2356adb0
new 135 6d12448b-a2ee-40af-b7d2-fe4231585439
new 136 58923ffe-e33e-452e-a9e5-a32159cef5b5
new 137 9e2b8b17-7250-4f82-ac5f-87b9fe10d9e3
new 138 c5bbbcba-593a-4212-b7ab-5a707e30144a
new 139 ccd6fecb-69cb-46d3-a88a-0dd223e93457
new 140 53297731-85c7-46a3-a945-b6b1a847fc39
new 141 bf4c9027-aba8-40ef-bbcf-c049e1d77e16
new 142 15058631-2d2a-4269-8375-ab76bc3c7473
new 143 1149cd55-d4d8-4110-a1ee-012bba83a951
new 144 8f35461f-33b6-48c5-bab0-160c729d27b9
new 145 50910f6d-9fd7-4632-af35-22ccee8501d4
new 146 21954ebf-4b67-4925-b4ee-ad660f16c953
new 147 fd20e705-260a-48d9-87cc-622d01991917
new 148 a566ef7c-4b58-4e77-8f7e-0c43455c1039
reuse 149 002 "zoom in"
new 150 52665dc6-5de5-469d-8be5-dce5ae7aaba8
new 151 904f3eb3-1367-4859-a1fd-014130649c1d
new 152 6ce404b8-f2b2-4232-9559-dd0c84e92b1a
new 153 2b218a81-a130-4398-a1ee-1618c814ef0b
new 154 9f5fba1c-d8dc-4387-8793-366a9850193e
new 155 fe91812f-4cd2-4478-858a-4cada764f639
new 156 d0b19083-04b3-48b1-92b6-b18e34a258fc
new 157 4a90c271-1928-4300-874b-086622ffdef0
new 158 8d12b6ae-d395-4db7-9cd4-962844547cba
new 159 9e3c6210-2eb7-4e52-89a6-cf020a151806
new 160 154bed23-40ad-4913-823c-e061d353eb42

ref 421a8ebc-af25-4935-a767-a68d47fd6bc0 "REF CHARACTER"
ref 73868176-8726-4b43-95ae-668096921a94 "REF CITY SKYLINE"
ref e0c70eea-6d09-4326-9a79-02581027960e "REF WARHEAD"
ref 0a73e969-f588-4e88-8cc8-32249e05ff11 "REF MUSHROOM CLOUD"
ref dad22543-55d2-42fa-b774-cf0cfe62f1f2 "REF RADIATION"
ref ee3b1f13-347d-4cb0-b487-644883a71ca7 "REF CITY MAP"
ref aa50f17d-5bb4-4e97-8b6a-0926ce45b8fd "OLD 004 (not used)"

echo "-------------------------------------------------------------"
echo "Done: 149 new images + 11 copies = 160 files, 001.png to 160.png."
echo "Select all 160 and drag them onto the timeline in one go (3 seconds each)."
echo "The >>> lines above are copies of an earlier slot: add the zoom or pan there."
echo "The last image (160) only needs 1 second."
if [ "$missing" -gt 0 ]; then echo "WARNING: $missing slot(s) missing - see the !!! lines above."; fi
