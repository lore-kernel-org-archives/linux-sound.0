Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798775764;
	b=z8qwAvQaXYWMi1lJ1bTNQ/11ElOKEqHTxY478QJuI26v8e8Br+uJaz+lzkuG9f+M0IkH
	 EhQHoRo9ZDwNZ84tehYzl9EHZwSvpbrs01PEb2OZjTd1BvVr7Kf7JpvsB5dQNPJUO4fKE
	 /mRS03pL8S74JhnA4m9HSqDEwX5JTiozGS3E6vx3+u7gq94wTh8Cqw1RyT9K2S/mZ2BWs
	 cwz4y2mGqsGRDuuTrCKebD0EnzT8jcrfXZyBT5QKWKmNGVzu+MyoHtSbd27NODR10G2sF
	 wrvU/UjPio0NeUZWMrFusrJRdHiS36UbTesd0V4cch8PB0XWiwmhZhWsOefHZWOBEmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798775764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8M0XxVXGIrfI3tYnBwCoyFAVH/GkaMeY0a0PAZ/Yzg8=;
	b=rHj5HlpK5/2NrMyf4+fqsFnboDvU1Bpz2Jqoim7jqO7ChLVT58v0Sb61ol1fHLbqNZoY
	 UK+3deYjkuZBQ4nZ41S3Vs46l0aIODl2cZiaFWA3rs0oFtFYN03Wr5muY4U66ds9DuqSg
	 4WWqpKe4a6jh94c2RMkV+82LQG7B7Mi+i3V5Klqw3biWYtX93ufqlvokxg79ufGuwQruB
	 yynaHu0Uco5E8maBHgSVVE0vJFjIiwLn452N7dXTbXyulvRezNadn/CJ55+RnC5nHFVu3
	 TLU0lsr61kr59WcLrObA8vM+VTEFt0sJKFbQB1sJ3O68I0sQTP1OfBeyz1XhTS797Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FN4zrZth;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D543C606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 03:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D543C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FN4zrZth
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so3714691a12.2
        for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 19:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798775763; x=1799380563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8M0XxVXGIrfI3tYnBwCoyFAVH/GkaMeY0a0PAZ/Yzg8=;
        b=FN4zrZtho/qH6iAcp9G9Kloxls8/B5QrRhGrUc1l7gwGe4tB6bE/fMbn0KXA99eclC
         C7doEFenhyh0DPhkw86yD4y/Z+CmO470+C1DKJYlRVYtHa4r7OD9wjMGy0SWcXRCX5qG
         Y+vh+pgIMnhtE6VRf2+7sfxuNKdB+azYYeYW+SEHOwd4I8EwDSo9o15gQqXJreaA0GOd
         ZFWAZZUEkNmYlpLO1xSwIgU4seJiNy8NYSJwUgwzt4PoUDzNMMFDKs+WN5/bVccXKu9C
         J4qP/r/+6e0uLk9yhODlVtGApNVAB+N6SqbVHgzIeoi/M2vRlK6a4RDn5nptiZ0EX+iS
         tbQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798775763; x=1799380563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8M0XxVXGIrfI3tYnBwCoyFAVH/GkaMeY0a0PAZ/Yzg8=;
        b=h6CvslnVVCKFvmaWNozsiUm2+Vmw78XzmUncQWlUjCDSCJHFjbeRagNTh3y1XmhZiz
         U90YnRLx3TdjMFFqZQwQIVGAgXz8vUx4El82b8hcM2R8HBy2AyLLFuLMg6aAM3F8nXVp
         ybrPASHfGaV9eXQcNdqXaAA77O4imhYJI3tXJpEhlz/IXY5bQRFNFicK5SE9pYAYNCon
         ZDpcHj/HuuFEHZNbJNSn8zQMzF/volE1amjwy4aKFRq5wTS0LTU74dRKCUm96dCBoc5Z
         5VVJTLwdGTKbGJJEX7+0GxypftF+/iWG8svjHY4njm5jeANrRsvzzpD+Kt5Xu/CXmhnE
         rwRg==
X-Forwarded-Encrypted: i=1; AL+hErGoXKl0IKCj/vZxanXbv8nqIx51L8BEmXS/mJ+get7QoFa2hSBoVrpdN3gv9k8Jw1Er9q2xWODdMIk0Ww==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFSvUjIEoUGJPZUJKNJadIP7eHjNDLxLB0im/bnFOHLps7eL+X
	5H7gOQ3SY5fCgcCzfHQ+Lj/XjOUxDG/JmNdwsL09YXHWLYspnmZctlQ7
X-Gm-Gg: AZFdTZd9h2GfYvvsMv7gShygss/C2ogKjBldQMiXjZ6u1dWjMZsW0wr1m/Q47l/nC/K
	81ZDa6GoWCH9uo77jEiPASoCp2dcDJaeyiibi+nWsDftStBFE6SeTIchQkXI6/Wt51n6p2Z9tw4
	uwT48m//WNnFuEuZoI+dTkkROcOMxHvojWx/utAtDMcW7FGiX9YbK5GJJ5aRCa8ECkbkwVw7p8n
	jiN9+1ASeMib0Hp6HUDoMNhUWo5bHeAfNL8WNPc7NG7bgxIIjtqZ/Olw53ffg26SvYzGWemreWV
	SDMfVzDwuoSrR7z6ONdC2EeJqo2JvN3gHeSlmBqksLlu6I37CN0oJ7JyumVZsOf3KRx74hm8tPB
	bvAdnJQY9f3zp8ELrh+iOZ/rVkaOFl1EOTFfquJ2GxLWRjaj30vVZ9lxP2UgzdsDx79km6lSvX/
	gOs/esI+khcS6rXi5JRF7OMpL0XFYFuv1vBI+5LioYMAKKey42y/4W/mkDt2tBYWUiLfvjmiDUo
	uI/qBgljU6RQPBvzgKgjeaEL1Qpnh1N1ZOzhEfeKn+AE9Skj1MwM4HaHPFIe1IQWJb/FpbmmvYz
	0/Ab9VJ5t6JD3l/oZAS5fZK3LIm4mgaLZmnUeSYF+SNjQi/Sr7vj4kW98Rf9L2+xBXsF4mrDpPL
	MxTk3j2GaZhMB1gQ4+uPSNNiOT0JKFh+aAxiJ4LzjpI+3x1Cvvaye8YTxT2cvGPc=
X-Received: by 2002:a05:6a20:2588:b0:41d:4e19:4575 with SMTP id adf61e73a8af0-430ddc0c863mr27494535637.38.1798775763009;
        Thu, 31 Dec 2026 19:56:03 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8-d504-77eb-9968-ab9.ip6.aussiebb.net. [2403:580b:35b2:8:d504:77eb:9968:ab9])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4d735c5bcsm951355a12.29.2026.12.31.19.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:56:02 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Kevin Lu <kevin-lu@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Sen Wang <sen@ti.com>,
	Shan Rizvi <shan@rizvi.nu>,
	Michael Coppola <m18coppola@gmail.com>
Cc: Niranjan H Y <niranjan.hy@ti.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	jml <jml@carbonforge.ai>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] ASoC: tas2783-sdw: use the EFI data of HP laptops
Date: Fri,  1 Jan 2027 13:55:30 +1000
Message-ID: <20270101035532.82702-1-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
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

HP laptops keep the factory calibration and the speaker ID for their
TAS2783 amps in EFI variables that the driver does not look for. Patch 1
finds the calibration. Patch 2 reads the speaker ID, which selects the
firmware file, as Michael and Shan proposed in [1].

Tested on an HP OmniBook X Flip 14-kc0xxx (board 8EA1, two amps on link
0) with 7.4, commit 9d28c97118d8 ("ASoC: tas2783-sdw: use the BIOS
speaker ID in the firmware name") and both patches. Both amps load
8EA1-1-0-0x*.bin and take the calibration. Left and right sound balanced
now. Before, I had local symlinks from the names the driver asks for to
the 8EA1-0-0-0x*.bin files, and no calibration, and the right speaker
sounded dull. That is by ear, and I did not test each patch alone.

Shan, Michael, a test on your 8EA2 and 8EA4 would help a lot. One 8EA2
owner linked the files for ID 1 by hand on 7.3, and the bus of the amps
stopped responding [2]. I do not see that on the 8EA1.

One question for TI: is the digit in HPSpeakerID the SPKID of the
firmware names? It fits on this laptop (see patch 2), but I found no
document that says so, and others have asked too [2][3].

cs_amp_get_vendor_spkid() reads the same variable. I did not use it,
because this driver would then need the Cirrus library. I can change that
if you prefer.

jml sent a patch for the calibration of the same laptop in August [4],
which was not applied. Patch 1 does the same with one table of names and
GUIDs.

Claude Code found the EFI variables, wrote both patches and their
changelogs, and compared the calibration data with the firmware files. I
read the patches, ran the kernels and did the listening.

[1] https://lore.kernel.org/r/179591783778.39.11436211495652753233@rizvi.nu
[2] https://bugzilla.kernel.org/show_bug.cgi?id=222079
[3] https://github.com/thesofproject/linux/issues/5957
[4] https://lore.kernel.org/r/20260824034153.50193-3-jml@carbonforge.ai

Kel Modderman (2):
  ASoC: tas2783-sdw: find the calibration data of HP laptops
  ASoC: tas2783-sdw: read the speaker ID of HP laptops

 sound/soc/codecs/tas2783-sdw.c | 41 +++++++++++++++++++++++++---------
 1 file changed, 31 insertions(+), 10 deletions(-)


base-commit: d496a20e49f7b4fe3c376e9364d70e107600b9a4
-- 
2.55.0

