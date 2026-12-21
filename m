Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851971;
	b=orvkXSRRZL351eMrY0SvjRt5ibUhOftk++xfgx78VT+7EDYMkmwHOd1kSEv8vapxrwYS
	 RbNXWBQSDef/iawm3ueIdtIQ2YWB8D8rFPBwUjLdKsm64djJYMcbTXJepIhAeXQz9qeuc
	 Ier+SCHck2RbmMRlMf6RWHObmot9Mn19CNXN22w5FcVxZW/LtcFM1R6sBQ40FyBOU4kn8
	 ynyq8vihhmd2uNHFVFMpKRADS6smSdXhJLG/TtUGovc5HMzhpx5gj5uDDPci87AQ2fTtc
	 /Odegr0jljeahA0OpMbqMgCozHA5AhMrb8JOq0cYOnCLwSZpW4ok6Wh9rayQbGkShGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=rFG+yvwHwcwKvk3ufxVi9gqpOV6DFM6faRHUlcWsiRk=;
	b=hXHwpO76EQOqx/FdZgmlnGsDiTTgJ67iPF2Dfoy7nNKGY+pSdRRbp54S/b9xELtvjRZR
	 5hS5kLLqx3SV/HGUrL1KOyVPo1fac46qqXhP/XgV3x9399jykcxAZzpNBLhICC5wdX2ZE
	 jr6lp1mrzmVY7JE1em5rhfkYjyXEGBCz3/YZ17PI1721VVvbfrK2E7L0reDenFnjx2lw4
	 aa8Gjbuc8p2b1WsSfjC1vUstCY4Lvk+cOEfe4/wOXuAMOs9RZSCncScSOiP930absqt/0
	 APscjrFuJ4L+mSXbJQ7WMUNqYQSHuQN0n+A+zqXT7Xw1/TU7LmTUG5ljOBYeVi4BB9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsF1U8Wq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A172606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 11:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A172606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsF1U8Wq
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c525b413cceso736873166b.1
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 03:19:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797851969; cv=none;
        d=google.com; s=arc-20260327;
        b=pAx+9DBpuHIEq3AzPSeyYJIfYJZxdmI6+1X3Utw/CCgKl1iEVL0i1z2/eROH3WhMF1
         Aotlo4bxQaUo7ojhNvn+PT/WjWwNpIsqD6JwYID9PJINyekl+09zzjAyNHYniCUOjEpk
         Fnjh1O4oNP6zyeR7gZOLBlGMsdRWCckOZ97GYmagHYos4iOO60CObDVNqb2lCqLnmZvB
         y5d2foOri41daWrm4BUu8RrDCo6HA+SBpmLpI4e72w3uM22PlrDqsnUGdjAapi0+UWui
         UvnoyfCwry4AqXsm4qT5UFccl19pGeB7zny+bTF4B3I75uUf7XF7Im1ihicnWNwFt+SO
         8X3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=rFG+yvwHwcwKvk3ufxVi9gqpOV6DFM6faRHUlcWsiRk=;
        fh=US9SxrPmjzkJHyM9Ay2Ws9c572uP8Zy0oZS3z2oizjc=;
        b=raoSJCe5UBy3Res3Ue0D8MyGZIqUpvnWuIvT+Z4aciug4kHu+/FG3dRbgpNHJngTKH
         6zFwRRswO17cleHGfUJLaIzwIN9mgW5Z6dCO8vHyNyAuFU7/I1yJEfq+WYnhVwrytjGZ
         WzrHTgp0O2ZG/JWg4mr48F4e2FmmryMLhVn2Me5GCkM2X2kfQNB2m4hEnOiARTpVzYhx
         FNfnxtlgxNg4KtLiSCGMOlE0FWKa2KqaXmq4w0PLCw1hAKyA1Ro/yMVv2NIxv9nSeYkl
         alRk6LqWWKTvzGdWIVHD3A1layCwBsnCWQZK60ab6tiN6H5ptHKkOOCQyW6V8o2fPd+4
         +VdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797851969; x=1798456769; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rFG+yvwHwcwKvk3ufxVi9gqpOV6DFM6faRHUlcWsiRk=;
        b=AsF1U8WqHR0hEz1vgiLed6IARDUc5j293njhj6idoc1hXId+IjE5BIkLyasO3X8op0
         FrYwrN/30iPeNG1dai3YSvcoFeqq6Or10IZMHIMP/giVn0y7slw8AibfsBuY3nsUzu37
         71XAxECGH7r6om6SFVi+sr9GjpFD/NB7AsIER4pxV9bHk4a2oLWLl/RJ+qgh3OPNEjrG
         Z3vnbceo6FNp7UVF2wQRRI4F/rAMHJu8+cNaA3gLkiWDfoTXZLyi7w5vVMe3zEGv5x1w
         liZ2JI9rZmtaK3lu22RAjaxn5OnPDm6GjANmOHB/YVDoJDXDQGQP51f3TP8qsCHEKWVK
         4+eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851969; x=1798456769;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rFG+yvwHwcwKvk3ufxVi9gqpOV6DFM6faRHUlcWsiRk=;
        b=I+laPHoZkpz9CpVu67ronB5rlCnSVjVxDmrPubtvllgnS5z+IYdWuvJYlhm2zaMz70
         dKnmXx0G2Cow9wUGY9JiYiMoO3h0JakSaL3Nr8WJUv8JPdy60Enm04hGsJDt3aGwsbOj
         WiVYjwjw50zo2MH0MKvsQTrq2Gec7+BKvXO0a5apR3utiYveTfaLz0+Og70Vm0WRtGF+
         6zv6sxNov8eqvmsVPjNq+oSeBsDNY9uEvsHYgmST1h/voTHJfODiGNydNnR4KCkWHDoH
         8WLd79wPA+jOASkNrCK/Bp6XndzWwsh2PIVYUucMaOmUUZUVOk95swHQ6GE7wZCyopx3
         +2OA==
X-Gm-Message-State: AB4q+uFWPmhqLMpC96tIZ3Pazhf7K9eiqTEpPO2EVUfqdJ6IzR0wAJYW
	uV8wS9oeEy+2sSrD6cGshcCTdVBA9IWjld4KjVy5+xvdmMAt/OBDVpu5R3dm6eHYpX+1MYPodH6
	tKxNbkOI+dKjmCzuXUaPUi4ZI/uMEN2o=
X-Gm-Gg: AZFdTZd5S2+sieQpUYsllJ6C2VubKIZtHnwAsl7O1D+7nqFFC9+elC8lKAE0xS960wD
	4qJ6LKhplD3MoH32vaKTFz1ykzzTxA10iJQlhOURsaio7NqQBeX7kdZ54mTxKt1tQG7ETr2tTIH
	dGdDnIr+CULoOA/nBphHBoGvWvMYL0nIUHUwnA0EbBe+fxv4oXiiVS7l5kI83S5hiJHEbuX8YnT
	Cwo0Vfk4vdEluhYC/0I9Jz9jZEfipH5oRG7fVxz/da9WAHC+5/LXcKmx0suJS7S5tG0WdRW8WoW
	TtwVrty0Q9J7C3UzODXhJNAnmlgK/MchPkAF3w2eYSON/2vAbUqkmMrn0t+hmWN/mfbTn+n9Bk9
	XcfgFqDemrXc9G6bfDkGGuIC/L72xscwCK6Prz+wyk6GdwsVQlI5YdQ07qQ==
X-Received: by 2002:a17:907:3c92:b0:c55:f8b6:dff7 with SMTP id
 a640c23a62f3a-c599c6e8ec7mr400747366b.47.1797851969175; Mon, 21 Dec 2026
 03:19:29 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: suoyu suoyu <suoyusuoyu223@gmail.com>
Date: Mon, 21 Dec 2026 19:19:17 +0800
X-Gm-Features: Aa3M54qbswmEdZoz6C0SeJsPDdPp_M5jM5j5EKFTz82jkhQjyAwB1RsG56BOKeE
Message-ID: <CADSKtn_DDPhwJpVdTKb-aBVMHEmKkjrr2yJH0UxnnEdkCohucw@mail.gmail.com>
Subject: [PATCH] ASoC: amd: yc: Enable the internal mic on MSI Cyborg A15 C1WE
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	=?UTF-8?B?QnXEn3JhaGFuIFTDvHJr?= <bugrahanturk55@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On the MSI Cyborg A15 C1WE, the ACP machine, PDM DMA and DMIC codec
devices are present, but the machine driver does not bind. As a result,
ALSA exposes no capture device for the internal microphone.

Add a DMI entry to select acp6x_card when firmware detection does not
enable the DMIC. Match the board vendor, MS-15TK board name and full
product name exactly to limit the override to this model.

The reporter suggested a DMI quirk and tested the same three exact
matches in the v7.3.9 machine driver on Fedora. The acp6x capture
device appeared and recorded speech with the headset unplugged.
Capture gain remains low and is outside the scope of this change.

OpenAI Codex assisted with the DMI entry, commit message, build and
mock probe tests.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D222422
Tested-by: Bu=C4=9Frahan T=C3=BCrk <bugrahanturk55@gmail.com>
Signed-off-by: suoyu <suoyusuoyu223@gmail.com>
---
 sound/soc/amd/yc/acp6x-mach.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 13703f6..55ed6cf 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -613,6 +613,14 @@ static const struct dmi_system_id yc_acp_quirk_table[]=
 =3D {
                        DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Crosshair
A18 HX A8WGKG"),
                }
        },
+       {
+               .driver_data =3D &acp6x_card,
+               .matches =3D {
+                       DMI_EXACT_MATCH(DMI_BOARD_VENDOR, "Micro-Star
International Co., Ltd."),
+                       DMI_EXACT_MATCH(DMI_BOARD_NAME, "MS-15TK"),
+                       DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Cyborg A15 C1WE"=
),
+               }
+       },
        {
                .driver_data =3D &acp6x_card,
                .matches =3D {
--
2.50.1.windows.1
