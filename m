Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300029;
	b=rlZKFSyrYXTQOByQj60yYmrEF7Hc0A5z/TkIw4inOKoPU++AltrvUm4b2mJwcbzAgalw
	 kjfLx+LBi8fGFYwPRuraKmS3JwHyS/APyNVNRs79ipNrQDvseTnC/GHo1cPFUvXymww9a
	 Ai1cV3EYZPm4+/kUbzYeYfmx2vRP2QutkS8fI5qTXGygYUkYDP37oS15eX+/7gKRTpJow
	 g62s5I9DfRYJdRL2TO6vObb40Nm/eaRShrmdl2pgD6G/zeWzzBTCdKR69VJ2wrn740P4o
	 SQT7E992T8KWmNU3orZ3hidkNOfakHGHKhKLRkmLzEXStrzgrV9PhV8KVo4WwPProNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=hVtOhPclOmelV9npbjBA9vdcaNrO3eRsj4ShE2fW+JM=;
	b=Km+TycEva0RiiB4pjgeabXBaAc58GftZqhOi5DLHBnllhW4PNPGRsTgrpEDDIP44jbuJ
	 VLsuGBL9ioDjExGkahgkLKwkfYC6Gi8z/potKjK93jfEPF6PcTtaY97RHFodFQe35swux
	 glBH3lwOnoHF9czbjrmq6w99xEBEx8x7wo6jpxJE08BCk/5++/UKPoV0aUtmu83AKdUXr
	 MuTZZkwYsHhp9+rQ8e7k6zn8wudvZFRTE8EY3epaitQVBOvjpAXV455TLkzWWF1JmFzdv
	 DDE3Mu8auD1gNvgrqClElHtj+J2eMmLoIbqVeD1ih6mSJxt0yE7DJI9D/1TdcPVKK2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAC2kxFV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE86606BCD9
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE86606BCD9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAC2kxFV
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b502b9b702so171369647b3.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 04:13:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796300027; cv=none;
        d=google.com; s=arc-20260327;
        b=UuZBxLzpUG9+i1iwuJZLGSyAvoPkdtMl/f7SsJe/tCEaKoJfYjaDic5xJxMZrAT0fE
         WalqGVOuR25C3CXVEG2fXuyUBP06Xb+9NGKW/HGkZj5/U0pz8DjplVh6ZTCvx1liYdKJ
         VdW5Z1pGk+MYG8AMrlt3MGa/6qhxhdEYtnKaT1ZZnhEtkmccS/L6ed9JC8Gkw6sTRkkB
         TotrfkDU/77OuuxL26310uiPCvx4ld8VpP+1iij0XT7g/RmNBVuZE1UkFG/hX9pxJMWs
         rWWILbk7wpgdTbqWnUyA8GgS6hHgmp1FOONghsAtKeOHaJBsJikjQQZ3hdiUC/ONBrTw
         qfvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=hVtOhPclOmelV9npbjBA9vdcaNrO3eRsj4ShE2fW+JM=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=szEOpsDSUK3zsoBsPqVPRJydVk7+sXqBaPUHn02B9xRHHgbHhZGsw1se7JCOvmZU90
         hPJAYzxfRyrtqsB7m456zuEoA+8GFiKtc5AViMsmnZMrOhus9NIM9R64dkb6Olm/FuPT
         LtnFBcmZO7TnVqMgo2McaGR+TShxj1cYHcw+KEouDcyvSQwCnv0TMwF++uBT/rkeCA8c
         b0nVEPR1Ro/fS4LnjZFzb54JpOdBb3cs26sGqW13zxPbbCy5+X39eGeStgdukaeMl8ff
         fqXf9apF4wni59pptyn4/IiYTCnM/xICgTGTB6oWSIZj+AeoTohr7sGiBADJF8ft1B0R
         7nOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300027; x=1796904827; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hVtOhPclOmelV9npbjBA9vdcaNrO3eRsj4ShE2fW+JM=;
        b=xAC2kxFViZGEQdcTLC2tMnW0MNZ5Wab4iL467TgF4REdOgjan0+voDYDP5tHx/bZb3
         icJqiz663DHNu1cs8KzN9rgj+ufjQbGHfdMmU1jEgZDJMJjffXaBHLLzUbtAbw/S041w
         f7Bd7IDyAiuY+i9bBRVrKmE1ns3WI39iUKT7VNLPFqKc/vk/AcbgkTVlUQ56p4Xl4lmQ
         6E+v96PgCGfbkwYiMECJoddLrBr5Z5x/6aaxiE/hOCyfp3RIn1YatXQoNKz5slYe/F+g
         nFQtCpHU8rhTd2nU3Y2KjN2WUksxiuratvX+6aVUVKIEtj+0ViGrVXnIJaR9mg8/y1JO
         KL3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300027; x=1796904827;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hVtOhPclOmelV9npbjBA9vdcaNrO3eRsj4ShE2fW+JM=;
        b=pCauCDRQRGFBZffFW8TtJK8z9iErzTzyWM5KFL0BX6XyHBEkaJM3WLZ1utHCVUhN+L
         eTRyWB2VTkzl0Cfn17eV+eXguBIo+XD8dpj/SJZmIFLCK9s/RrqEaZsrOSBykPHxBRpi
         wmZg3UoGy2pGnzyBk2sW0PV/T+138K/ImVOAZPCwgUM+clEtXvaI0h34Ovgu5YzCj9MM
         rHOt+FzrkNYUrCEHSTkpCHNZVYqn37CjKACgIZ1ZBETkjvJTOsa4OG6HCG9xmn/OSxAe
         Ow6tIKzNbDOsbNsgcr2Oa2EgRMytnKgHMT8OUS3KWR4MA3ceJ+60wjxRZrBfm09wGO7u
         h4HA==
X-Gm-Message-State: APuU4Z+Y4YdltRRDoRb/dwBh+28F2dte0OqowS1r3wTfb83mP00HUdGX
	wK5u3HK7hXQsnHcad8KMNLOZGmeP6gkXoN1Ag2sRSVAdNCFe3xxSHWG7i75BM9WbcSIH3NKITsm
	l15hZ12SNI+FIsA4vVsCXp8/ZmPe8C3n9VA==
X-Gm-Gg: AZFdTZe0yYAAkguIlfvfAp+ldFuRQaIy7EeF819YS/MLOMau5rxadrMHKDls3PR14TC
	jvRvyCHCxZSYYTeIKyY1sRElRPWm/ufVtgNLjcy/P/h+DnZ5y0VPQFBpXHE/ovq7eMZpr7/GbsB
	jLiezFFCbwQxwbrK4MjIYujwcMv+P/0PbKuNK/RBIt8XhZmc4l2QJzUGEaVIW9Rt5r8ydEyyBrH
	+WuujePejKDtryIE0Rwyx+mo3tcc2VgMeSxGmpSVPNgJSxQZKEmG/x/6qPqUUfcGuQUObfaHTuP
	XnEEpROPsYgv6wb32ifpuGGeifd9GS+gLJeP+6FFwbc75FfOyIblyZXeo59Sy4iep7ghl4bGGW1
	qYP0MAKiUZziKmWJQNw+97z9Vm3oOr3JV8KoalnlPQESOWYHTHACKYMvtbw==
X-Received: by 2002:a05:690e:1449:b0:67c:b95:6753 with SMTP id
 956f58d0204a3-67df451a476mr18690854d50.146.1796300027629; Thu, 03 Dec 2026
 04:13:47 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 04:13:46 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
References: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 04:13:46 -0800
X-Gm-Features: Aa3M54ou516D0Hsv4E8-xLOvwf-YnvPjT7kGa2d-zsKI2bLDKPvqS14mfDvUG4o
Message-ID: <CA+gYdc2VCQqyXKCyT4HtfHPzwL=V2KCKmkYdq6TcM6CjD=NPJQ@mail.gmail.com>
Subject: [PATCH v3 5/5] ASoC: amd: yc: allow forcing the ACP DMIC decision
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Board detection can be wrong in both directions: a board may wire the
DMIC without being listed, and a listed board may have it disabled in
firmware.  Follow the snd-intel-dspcfg.dsp_driver convention and add a
read-only module parameter so the decision can be overridden from the
kernel command line or modprobe.d:

  snd_pci_acp6x.dmic=0  auto (default)
  snd_pci_acp6x.dmic=1  force the DMIC path on
  snd_pci_acp6x.dmic=2  force it off

The override is applied inside snd_acp6x_platform_has_dmic(), so the
flag handed to the machine driver already reflects it.  Forcing it on
initializes a block that shares its clock domain with HDA; that is the
caller's choice and may break HDA on boards that do not wire it.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/acp6x-quirks.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-quirks.c b/sound/soc/amd/yc/acp6x-quirks.c
index d6df3b8..6a07203 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -18,6 +18,17 @@

 #include "acp6x.h"

+enum acp6x_dmic_mode {
+	ACP6X_DMIC_AUTO = 0,
+	ACP6X_DMIC_ON,
+	ACP6X_DMIC_OFF,
+	ACP6X_DMIC_LAST = ACP6X_DMIC_OFF,
+};
+
+static int dmic;
+module_param(dmic, int, 0444);
+MODULE_PARM_DESC(dmic, "Force the ACP DMIC path (0=auto, 1=on, 2=off)");
+
 static const struct dmi_system_id yc_acp_quirk_table[] = {
 	{
 		.matches = {
@@ -857,6 +868,9 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)
 	const union acpi_object *obj;
 	acpi_integer wov;

+	if (dmic > ACP6X_DMIC_AUTO && dmic <= ACP6X_DMIC_LAST)
+		return dmic == ACP6X_DMIC_ON;
+
 	if (!ACPI_HANDLE(&pci->dev) ||
 	    acpi_evaluate_integer(ACPI_HANDLE(&pci->dev), "_WOV", NULL, &wov) ||
 	    !wov)
-- 
2.56.1
