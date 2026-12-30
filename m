Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640133;
	b=MLSanCNsi7Tn/wWIgwGfJ+qMNzkuw44EpNv9kLgDObliZ2CnZiHuMWi2ds8/1JEhqmPm
	 24hjmta30ePCu6KMKsMGJA0/zsOlgyIGRa50lj61bDyyd1eRxkQXrsg+ji5TSWixF4np5
	 S3G05qAioGDYIvibjsYK++K50HAVAYJMAnS5wtgsqbi5ihaJfbz5d1gbl5stpxsR7wO73
	 8Mx2cmXt9ywKgnk5aNJi40vC06Qd1Ryhwxs6syWFiUffXnnqf8sHBUo85DZW4EfBrtGA3
	 yrqpDVQnQwyGEys9WuFcLLUCHy70cfaxssfifhZToGAJFuKXHHKAfg1WhhEn3fhS/Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NsI2U+/unfNUJQwKM90WzI7B9v/MiRclQop5a4e9uCs=;
	b=KDPAlgZQAAzHLLvGu3SaQTCLAjtfcVKf/PAObFE/XL9UFGms0+GQzJOxJzslkCpxw1zh
	 85KXLFglGcQGAUArdM7GAPBsVoiGSEm/cXCe3JgbEAx/5DkgpsaZP0ILuSFBmKnABybCm
	 me3L7r9PoxpJcjETzUwG34NeK1Jmt/TqmlzbH2lACbJk7SU/0XBZfMrsR8Pyh3Yo4qGRy
	 hOnVTb+fAt2z5xUwoQecdW3s05pcj8mKm3SZwvsA7SrC6Ov78PPFmJNSrAhpW5fz5t+wC
	 7VrZZjK8M0XXtSOc0RpBNpeSMYGDsSekdWKYnmJg8hrQ+ZWiniE+R62hkKzxP8pzb+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsUxGp3Y;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE05F606A682
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 14:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE05F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsUxGp3Y
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so4341846f8f.1
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 06:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640131; x=1799244931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsI2U+/unfNUJQwKM90WzI7B9v/MiRclQop5a4e9uCs=;
        b=AsUxGp3YGCs3xM6M7yg+YiW+V63dHWjXl/ILX04MesTEc13TrcXJvMkD5y7kICE56a
         P4t33UddfKlb178BVjii6pJKMP2JXhsta6dkNqLUwYZPvdrZjJ8adTJwcmu6ah20WXJz
         v5aMG+oc40llLcNXVdDZKlsMPjvyiHWSv8zJBZ7YZSiY2unx64RcN6dHY2fz9aUNCgfe
         jMcpBDEhZ3XAjXeaN2jwMlhWI2G5gPVoKaKVBDr4wbP1U1jB/YCx5LdXL/IC0Vwl08qA
         kmPR2gL3gZc177t/hYLUiWRDMshAdt6PiZTZcPprwF1U9ZyiRhtiFSgRMtUNe/n5pBjF
         ExJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640131; x=1799244931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsI2U+/unfNUJQwKM90WzI7B9v/MiRclQop5a4e9uCs=;
        b=QkX1Ltdb9T3fWuNQi/Lg5vJSZJwNhzg8Yeb4rnWHVWAZ9zr7d7LkBYsGRj65CDodXu
         p0E9OJMl3bHJvege11vs50j/hSX+fjjdPM/qIADrwDJWf33BNyi6sLCADwCdO9/0MGW8
         LTzMHGla4XDyH233J2iNE0h5H6yUk0EFbEVz14mFwPt3ZJMx129QvgXn4J8ltYucpG3V
         gQaBeu4qDfGcl8U5Iqtvzn54kymhw+1VVM9xsMtgSCvt3HL4/dsqmCVXC0h/SzmCLlMW
         f3kO2iGM2Cejq9WiBhOS7gdCg29WtVk2gcwNhKWdmC/j03HjeUzpGFj/XSQ/QzxXaaj1
         NEgQ==
X-Forwarded-Encrypted: i=1; AL+hErHe0xQjMpTJ1VRJRCeJhdQ4f7BqZHbiY5wWt7IEa6iMnnukJPwAcvqXT7gUW2l8TDlrBOas9psu1qdQtA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYiKLbAeZy6PF77H5Rrh1JqGj1Z9XK+BF7WoIgURUy1YVZfii9
	7jcmPuqRX8OJ68gkdhZrvoujokCsDdQQIofa5peTcSu4HwjpKsPNjKrt
X-Gm-Gg: AZFdTZfleq0RBdCF/QFenDdRe1rLwtOfA368W46d7fhLHm6ICRD2ixtx8BkZg1SQuTL
	alKziALjd0IKrMaqSHd8v0Diu9jzl1G+05fvztrCH9QoMAuLAqdC7GQMo+G3xQ2vzXNeSmyCw1E
	7LiWyz7xWvtSx/MAkSQ3q3/zENhyGMD4uUlcVtCTCwFf2yb8n4R8pYHXGWujA2FszuCP+Kmtkwo
	3RGdNHYZmGYzexYhhEBrKX1fmAHRmJblPVJVFq80uwYPIPCnpJbrWHbdJRd0m4DuM/2C2S4kB8y
	Yg4Zj/g760h6+P0l/+zNvE4sGnxJtPyUQJDKsw158WDJlxHUiw6ZUEhgH/+zMsDn2j/iEEUHMl2
	Kh0RcmlfWbKnMIIxZWqFt+WVDFK79pcjIlyl+JZRbjTE+/wPjn2xhOBsqq1ApHSKtyyfm62IhYP
	HtRCDUpnP2lCLcKJ4jB7Wo3PkBuMfvtNfDLuYFAUcj/epL9aZxC4poqq2rmvWbZis3uEc8kMf0F
	Vzj3zcK50QpB57DuTc9bErpOfPqXlTbp84kVdx3dttr4U0RLECnv6fyiWF+DHTTpqYgIniahkmC
	rW5BLVu2hHcXHenCMB+7U9/+UR1jnavxovwfMM9MEs3VqCd5nAmRNgvJlcO3oz8xQpdnrYsTvt2
	wfIVv5RJgxvi99/HfZxJjMQLSocqp
X-Received: by 2002:adf:e942:0:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4effbcc9472mr34179530f8f.35.1798640130985;
        Wed, 30 Dec 2026 06:15:30 -0800 (PST)
Received: from laptop (82-67-47-146.subs.proxad.net. [82.67.47.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm71724125f8f.9.2026.12.30.06.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:30 -0800 (PST)
From: Dorian Cruveiller <doriancruveiller@gmail.com>
To: tiwai@suse.com
Cc: perex@perex.cz,
	linux-sound@vger.kernel.org,
	kapoorarnav43@gmail.com,
	kailang@realtek.com,
	rf@opensource.cirrus.com,
	david.rhodes@cirrus.com,
	sbinding@opensource.cirrus.com,
	patches@opensource.cirrus.com,
	Dorian Cruveiller <doriancruveiller@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Fix speakers on Legion Slim 7 16APH8 with PCI SSID 17aa:3876
Date: Wed, 30 Dec 2026 15:14:33 +0100
Message-ID: <20261230141433.30505-1-doriancruveiller@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Legion Slim 7 16APH8 (82Y4) has PCI SSID 17aa:3876 and an ALC287
with codec SSID 17aa:38b7. It used to get ALC287_FIXUP_CS35L41_I2C_2
through the codec SSID fallback, which matched the SND_PCI_QUIRK entry
for 17aa:38b7 added by commit 99af5b11c57d ("ALSA: hda/realtek: enable
SND_PCI_QUIRK for Lenovo Legion Slim 7 Gen 8 (2023) serie").

Commit a7c800982bd0 ("ALSA: hda/realtek: Don't apply the Legion Slim 7
quirk to Lenovo V14 G2 ITL") added an HDA_CODEC_QUIRK entry for codec
SSID 17aa:38b7. Codec SSID entries are checked in the first pass of
the quirk lookup, so on this machine the V14 entry now wins over the
fallback:

  ALC287: picked fixup  for codec SSID 17aa:38b7

The two CS35L41 amplifiers are then never bound, no DSP firmware is
loaded and the internal speakers are silent.

Add an entry for the PCI SSID 17aa:3876, which is matched before the
codec SSID entries, so this machine gets ALC287_FIXUP_CS35L41_I2C_2
again while the V14 G2 ITL (PCI SSID 17aa:380e) keeps its own fixup.

Tested on a Legion Slim 7 16APH8 (82Y4, BIOS M1CN48WW) with v7.4:

  ALC287: picked fixup  for PCI SSID 17aa:3876
  cs35l41-hda ...-hda.0: Firmware Loaded - Type: spk-prot, Gain: 17
  cs35l41-hda ...-hda.1: Firmware Loaded - Type: spk-prot, Gain: 17

Fixes: a7c800982bd0 ("ALSA: hda/realtek: Don't apply the Legion Slim 7 quirk to Lenovo V14 G2 ITL")
Cc: stable@vger.kernel.org
Signed-off-by: Dorian Cruveiller <doriancruveiller@gmail.com>
---

Notes:
    The root cause analysis and this patch were prepared with the help of
    an AI coding assistant (Claude Code, Anthropic). I reviewed the change
    and tested it on the hardware.

 sound/hda/codecs/realtek/alc269.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4c0da98cfe42..2681d9b647af 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8921,6 +8921,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	 * Pro 7 14AHP9; use codec SSID to distinguish them.
 	 */
 	HDA_CODEC_QUIRK(0x17aa, 0x3875, "ThinkBook Plus G3 IAP", ALC287_FIXUP_CS35L41_I2C_2),
+	/* Legion Slim 7 16APH8 (82Y4): PCI SSID 17aa:3876, codec SSID 17aa:38b7 */
+	SND_PCI_QUIRK(0x17aa, 0x3876, "Legion Slim 7 16APH8", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x3877, "Lenovo Legion 7 Slim 16ARHA7", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x3878, "Lenovo Legion 7 Slim 16ARHA7", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x387d, "Yoga S780-16 pro Quad AAC", ALC287_FIXUP_TAS2781_I2C),

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

