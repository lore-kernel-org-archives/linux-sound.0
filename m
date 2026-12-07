Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643820;
	b=U5qpkYqW9p9UJ0x+ay9FEFTAMnRag4bb3WoBGrGv4Wehht8ZUMJxFDcvZaYBicbzRDZB
	 IqhXAutLoo4oHzsMiQw2vGyFjQT1jdiomXZKB1zCVsPHA2rviMMkT9EBnLUl66JcHSXG/
	 xpHfWPBEjYwXUXhZAjW+9anAo5VEeqdt4UBKWEAqbKMRGpLrVNVOQxUEDREnRtLKSbcoR
	 E9D3tcGmdbNlrQ16BG1g/02cdJwbK0sSC4uJuOn26cRQV9to2RTEl48cfpzB+gHzjhO9S
	 WJ/4UiYr5VUaE/z2IrpBbvJdP2pYZ3gF14RtaZxoRQ1lxX8zvXbpsz2Tk4Jj5R6CgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bli+Sm/dTqdfOHdiNaq7bWhuNH3sFTgrckfs38aXmto=;
	b=kOZE/UAwDormJ5GYIxrR0iK5+iRQA4/09NMJZnz4gtxwOYgLAqIookJiLZgfw/CvK+Jc
	 jZ4+8xxYdQjGasAO/loS3FaZgJ3k7PQ5rei+1TvpJbuP3Ofnsq4MJ2JMyWdUw0VRV43wD
	 Nqu1t1hbAMU/WwrJiwqCBIJdF0+I5e+YYklXDdux2g9zaXD5UHZxiZM93Bl4zOrdmf0vE
	 2o4a/gxqiendTBInluGGsiywSuzGuYjr+mWWm6ZZyypD9c2rWfqnbfVZ9ESmrk0OJ45YH
	 ffzug4Y6nOlUXLRgLF1YKWD9Otijv0VigZGxCLM+RpQa/L1sY3X+eB4qiJo8IBzurLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxWl1DgK;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7762F606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7762F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxWl1DgK
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dff56e9033so795697b3a.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643820; x=1797248620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bli+Sm/dTqdfOHdiNaq7bWhuNH3sFTgrckfs38aXmto=;
        b=ZxWl1DgKRQeBnsrVZXWNLVEvxhygO41waHEFSpAh2ZaB+fKRJkf1UM3IkOQ3Y8JQUd
         Y14qupRzVng7dugg7TVqr13R1u/nRwbt03w7BEiQEXdXVOCDnaR61bvHpl9kwqNYMsuB
         fDsYfiMjsviYYsYxkwiVv0mVuoB09x/atsdZpeCjGHqBJrtGZXxjLw3c3HYD30dB6Rjj
         8JrgVh0EIlD/wLJyaKlZx+FVEctdCK7Aruw+XRGl/YtuH93g3y5TceJPB1eINluP+j/A
         0gXPqvY0BXTQmpmMyUdZdFmgpFIYiXjwp6ZukxTAuHkxyhBrm7wUS/VwyUJiP+iH/lPX
         jbfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643820; x=1797248620;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bli+Sm/dTqdfOHdiNaq7bWhuNH3sFTgrckfs38aXmto=;
        b=VuzczN6oFx4fBRdhd16FdKQsbUTpit+Bb0ZRGz26+0H79FHjKKHj5pjTfe+1yjojZ+
         8bECFy3HLuG0PT5BJR1zxM9rQFsG9jo91bdU57KxZPLdD/oIsoos550uX6YKh8nWlp3r
         sEbil4s7QZVAxBS+gKeTB5JbNNV/zQIfsCZfC4Dr0HgnrVryfQdTkacSGDiZiTG++i3N
         bAMYKCauPPfkfVsDGqrDDDgyPw14Chf21scPIdlgGi7ph1i/7dy+/oCtGYgLOTPJcfAL
         g2ndM+AZMEUIfqB/DAjLxYl7Px6AwiWaCsE0cmfptsh7M6qANcz1P6i/K967ZvoLSUHP
         Miag==
X-Forwarded-Encrypted: i=1; AL+hErEZsVZCbcuobF2z06qXlnBN54sVfzbTMWUewQZinFkBG7jcXQL4taXZSEeAIdYGVyf14zWrL1hS0/vXVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFSCC1Y0nGS4oV8JFcGFJTc2bkCpg7VmE3+8ltIeceQqdaRtzMK
	BHGcdYjrjpBuLVihwjXUF3DsQghYByt/2UOFerEaYHUKXCTHqwfXZh4Z
X-Gm-Gg: AZFdTZcc735Ts0HF3wPpiHJnq9wJOaZ+iRB+/fvdeYTWL7Iqu3JGor4Sj2etyAcw/pM
	9hUwsEqy8O64B9Z5/18/ve4oLlcA85J0LmTX8C0hj+EArvY1srNq0OLwUPHedpcAYoL8WjkhvpL
	qZr1T1Mz8yvOWdbEEtGCCdfC8eV5XJmlrIg8aThu670XR4r1QJSp1MnKF3wqQ+Sux66yP3fhdTV
	0PqbhONEp3yfmkngW+qH6tqJqlYWtGBDBGaWXB+IU4HVuWAQjQr1xuCpG8tUyNnJR9VtT7iH94Y
	rbZSQL8/OL/q/7nTHp4nj6aDkV+ThjiLuG0Jbl/FR+YybHDhbznfwMDuHSQzXO6eo5r/RCndPrE
	BPX9NMrlPMiuiYvLaGoT1ITsDFFEqVYOLCLzyE5ilI0LVST7dj8LmQAGdAezIgS6Qqr+jZZql4v
	GkkWKraIAGYz81IOhLwiMkHfUJ3aFtgXJ9jjgPeoXp0PNmpypLgYUM5DBShEBJd9V3u//9vdFXN
	mRU3JPyF8d9igI2bic+4xoJQdWAUNJLXAdipX2hNcExcqy3G8hm4SCp5oHEgQPUZfJs0X3gCteC
	hZjlTuxxZLo4p8vlW2HeMGuv60DDQjZB1nIxmmt1g7zW+bhVLheGIChXoar9WdU0hRCHrBfh/xY
	23heNK+8nTIHpL9FasU6YhEBkhGn72smstuIWpherLyjnKA==
X-Received: by 2002:a17:90b:5608:b0:3b4:12a9:2d8 with SMTP id 98e67ed59e1d1-3b5e056752emr8504204a91.2.1796643819697;
        Mon, 07 Dec 2026 03:43:39 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm7574903a91.3.2026.12.07.03.43.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:43:39 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: fsl: fsl_aud2htx: Simplify resource management and error handling
Date: Mon,  7 Dec 2026 18:43:20 +0700
Message-ID: <20261207114322.491638-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use devm_pm_runtime_enable() to handle runtime PM cleanup
automatically and simplify probe error handling.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: fsl: fsl_aud2htx: Use devm_pm_runtime_enable()
  ASoC: fsl: aud2htx: Simplify probe error handling

 sound/soc/fsl/fsl_aud2htx.c | 35 ++++++++++-------------------------
 1 file changed, 10 insertions(+), 25 deletions(-)

-- 
2.43.0

