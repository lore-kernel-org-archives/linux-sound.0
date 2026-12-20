Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797801527;
	b=YOcVtR/gR99+5L3Cp0hO1ijkL4UwVpspmRFVvuCaeCwyDkx/GEjmdlxh9/W0w0ihTPil
	 aHrFRZwtYk/qPKggkwxJWrg/GUAJGOnL0XAbk6zpZ4SLM+i3I1B/IMWHMa+erpri49dpH
	 Wrw0GjAA1CwSdmr49PXqmJuVzsLyD5S/KP/YVRN/Un3Euo0oOPR2EP8JYRGTSQ/Oox+l0
	 TpNi8IzSGjw68HQpBdAq4lUv82Y1x2fHB+n6NDEtrF6JVgQ3iMGM6MOGOX/VI2BLw2H1k
	 2kvFdWgokiUUrFLDZ4XUUvxEPWXwVQANOnYPCgjuHT91hkqEERop7mCb7jatEtIxskg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801527;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UoGx64HeZqN1xyx2DCKHSojCneGZLskA7uJ+xIrpH0Q=;
	b=KPMtSgQ3iLM5C30z2iZqxsZgMuKFcgE0OeEu2nZcCLFS1WrI//QzXrxRKUZR2/OXTSQh
	 /PDfFxpj57+iimvMZ54DOn3oxk/9ok0Y05sRq/scnj4Oah5JabACYNrJ7w1PgVqcDD77z
	 PiisiEly7uOr5n+zdYnO9LKNciXWV7qPYjOHl1/UXrZv3qszdxyvN0juzwXDEwOvKzMPR
	 5DEioBYHEF5GqQPomYlkq3B69Z3a0G4XkDqN4e0dKl6o4EF0szruGYgF2l7sPllbikUBS
	 h3uP7Ke4r3+pJN46jH5Y7bD6x6e2WDFFDUl0Rlju2yWyhDWJZmkKvII2+pdtrGsG53Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8grN55r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAEC606A31A
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 21:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8grN55r
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797801527;
	b=IRPq2IP4+sVGmvNCFsWRf1sOR/PhkJI6Tcg/Jz1qR8h2K9tpjLN4IcGsMiXapY9JP8mL
	 ActVq6FG360DroFDJaGV6OXIQfdLb31HQuokHHS9kb4iCqQ355C2YL+D4V4V+IyWu+Nw0
	 bu2x+3c13bKmpddXqwZ/QULByfWIL0NYvVKhG4RSkI31zwCQgkB2Th1QyWcDGUtYXriP1
	 hHesvoCoxxB8FHlB8TligLZLP8hDy73U9G+pjbI6FrX5coUOISsDYL9Yq5dfWP85B0hBE
	 0sHKxX/Un0w3jP6j6m5cu1jVgAWMZme8vJ6wQsUUFl9Qq6cKlWyAoACaJDqHA+9bN3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797801527;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UoGx64HeZqN1xyx2DCKHSojCneGZLskA7uJ+xIrpH0Q=;
	b=DC+GrqNGPeGy6IYEusyjd9662i5Pu0vM4qt+aijJD3Lp/4pnocDZ0rSeSKPZvYnQKPSD
	 9U9qWi2lvYsq7RqM08aSMbMAs8tLvN5bCSNbNNppq/7k2R+d48oNztzE6aillxm8+QWLZ
	 CepM1pL4FANV9PtAYpIyw9YXhM+4nPCsKRiZq9r0A8SwNkMA0T6TYBRRQa2QJuBrPcpZ5
	 pZJN3HEA2TZq5faEcR8Fc5ZXPbIw6mFCLvmMZ9dk3qHKkoWAXn3qk/o6FSKl8NiJZ1WHO
	 B0myRJ5IwVgQSroRA9oa+tqlvenfBKlEFAdY4ly4uCHVqJEcnXQ05v5KuA4MGGkOV8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD6C21F000D9;
	Sun, 20 Dec 2026 21:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797801527;
	bh=UoGx64HeZqN1xyx2DCKHSojCneGZLskA7uJ+xIrpH0Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=T8grN55rhJntNwMy2BWD+PiNlhSa2j+TIhUuflgLg154texOHBkA2GsggytltwJZP
	 EcI4IhmsWOWgp3TPBm0V7bIVJ1BH24VO0kKp9OtzYKc14DEciRXo8/37XtfbE8gPAC
	 47QO3n4OCyWykMRAOog4dcnU07zoAA5BOCLLZb15dakB+kJNInGv9RIQDTnvOPVEZi
	 8oQ/JeATT+1k+Pn0ZLZcBFjKxMASiobgChkGFK3y/UWI9cZ3/8kNI4WhOaGOxFOkOl
	 FmSmxUK+JdobEE8AdMH8btIhBXbN6ZKxdrdl389MTzLBdLa6cZrsWsOOw6H5hg0B5e
	 QgRhkAS0MBROQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A2A155DD9;
	Sun, 20 Dec 2026 21:18:46 +0000 (UTC)
From: Rayen Elafrit via B4 Relay <devnull+rayenelafrit2004.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 22:18:44 +0100
Subject: [PATCH] ASoC: amd: acp: add ACP70 SoundWire machine entry for ASUS
 UX3480KA
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-ux3480ka-link0-v1-1-bdfd0b2bf78c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf21gMrVFcxXpIsSpDpYoCYog3
 r3Qd4B3oWoxrQh0oehh1daMQL4hpDnmSZ2NCARheXkRdvv5aDteovtaXtjJs1Vh9qnrExrCVvR
 j5z8c3vf9AwzHsaFgAAAA
X-Change-ID: 20261220-ux3480ka-link0-254e2001c89c
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, Rayen Elafrit <rayenelafrit2004@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797801525; l=2823;
 i=rayenelafrit2004@gmail.com; s=20261220; h=from:subject:message-id;
 bh=pJ/1xCSMiKBUgGGYf88KJU1RjC5/XPPKBSfBAA2d2/g=;
 b=qriBXiRYbkdkFfEFfnaAcSj/DTg4Ux1a/JC83zXrrMM5EVHE9vfoptQJGTyruMcFQDRhwl28N
 bghYCOXalBbCbLpDPEzH/AiqwUqaklBcASiGyOHsX2kWlkcoujREE0p
X-Developer-Key: i=rayenelafrit2004@gmail.com; a=ed25519;
 pk=CbstSRn6X96OfrPtdJJb2OeFe5OAvNBf69buLvYvrvw=
X-Endpoint-Received: by B4 Relay for rayenelafrit2004@gmail.com/20261220
 with auth_id=1942
X-Original-From: Rayen Elafrit <rayenelafrit2004@gmail.com>
Reply-To: rayenelafrit2004@gmail.com
Content-Transfer-Encoding: 7bit

From: Rayen Elafrit <rayenelafrit2004@gmail.com>

The ASUS Zenbook 14 (UX3480KA) has an RT721 and two TAS2783 amps on
link 0 with unique IDs 0x8 and 0xB. The existing RT721 and TAS2783
entries only describe this layout on link 1, so no machine matches and
no sound card is created.

Add a link 0 entry with the RT721 limited to its jack and DMIC
endpoints and the two TAS2783 amps providing the left and right
speakers.

Tested on a Zenbook 14 UX3480KA (BIOS UX3480KA.303) with this entry on
top of v7.3.9. The amd-soundwire card is created, both speakers play
with correct left and right channels and the internal microphone is
listed by PipeWire. Headphone jack insertion is not detected yet, which
looks like a separate issue.

Link: https://github.com/omacom/omarchy/issues/22972
Signed-off-by: Rayen Elafrit <rayenelafrit2004@gmail.com>
---
 sound/soc/amd/acp/amd-acp70-acpi-match.c | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/sound/soc/amd/acp/amd-acp70-acpi-match.c b/sound/soc/amd/acp/amd-acp70-acpi-match.c
index 951d582d8e2c..0fd225765b4a 100644
--- a/sound/soc/amd/acp/amd-acp70-acpi-match.c
+++ b/sound/soc/amd/acp/amd-acp70-acpi-match.c
@@ -761,6 +761,41 @@ static const struct snd_soc_acpi_link_adr acp70_rt721_l1u0_tas2783x2_l1u8b[] = {
 	{}
 };
 
+static const struct snd_soc_acpi_adr_device rt721_l0u0_tas2783x2_l0u8b_adr[] = {
+	{
+		.adr = 0x000030025D072101ull,
+		/*
+		 * On this platform speakers are provided by two TAS2783 amps.
+		 * Keep rt721 as UAJ + DMIC only.
+		 */
+		.num_endpoints = ARRAY_SIZE(jack_dmic_endpoints),
+		.endpoints = jack_dmic_endpoints,
+		.name_prefix = "rt721",
+	},
+	{
+		.adr = 0x0000380102000001ull,
+		.num_endpoints = 1,
+		.endpoints = &spk_l_endpoint,
+		.name_prefix = "tas2783-1",
+	},
+	{
+		.adr = 0x00003B0102000001ull,
+		.num_endpoints = 1,
+		.endpoints = &spk_r_endpoint,
+		.name_prefix = "tas2783-2",
+	},
+};
+
+/* ASUS Zenbook 14 UX3480KA */
+static const struct snd_soc_acpi_link_adr acp70_rt721_l0u0_tas2783x2_l0u8b[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt721_l0u0_tas2783x2_l0u8b_adr),
+		.adr_d = rt721_l0u0_tas2783x2_l0u8b_adr,
+	},
+	{}
+};
+
 static const struct snd_soc_acpi_adr_device rt712_vb_l1u0_adr[] = {
 	{
 		.adr = 0x000130025D071201ull,
@@ -1063,6 +1098,11 @@ struct snd_soc_acpi_mach snd_soc_acpi_amd_acp70_sdw_machines[] = {
 		.links = acp70_tas2783x2_l0u8b_rt721_l1u0,
 		.drv_name = "amd_sdw",
 	},
+	{
+		.link_mask = BIT(0),
+		.links = acp70_rt721_l0u0_tas2783x2_l0u8b,
+		.drv_name = "amd_sdw",
+	},
 	{
 		.link_mask = BIT(1),
 		.links = acp70_rt721_only,

---
base-commit: 649e54c0362dfeaec1a2cd8d41331ffc93a471d4
change-id: 20261220-ux3480ka-link0-254e2001c89c

Best regards,
-- 
Rayen Elafrit <rayenelafrit2004@gmail.com>


