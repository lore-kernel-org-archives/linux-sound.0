Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643725;
	b=ORuVWwpmHf8AiDG2hoMhhrEoOcUqItBQH6dHd4vPw9sQUY38woi6U42YNoLh+Cc3hsgi
	 NTCQQW/lXvvdzPXexH3GoBe7stSzwtBjdEGTQrQTVL8S0OX+b/OqaUabV0kUnmmdHCC2F
	 eMqX3rG/u3BbszaNKKuB+IDElrMTlMYORFoPKIcf37bx6oHT2cE2C6mZJV5i/ofuDQYTT
	 mFcy3zM0JrR5+N3SZvNtwHMxMPCK0+qXj5+1PerkqWA7+3lRg7G/BhxFIcuNy6WCpxk72
	 UW6/OTecwrwDAZ13ptbyVz5J+BtRFwG9o+8p9QQRxdAdhr2hcjexolGoCZQxoeqT/gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=shVNx1KtN8rMJqOepZNz1O1WQ9fmfTA+CXjjrSFDBy4=;
	b=rYvvgItHTCqtOIfQvMKfgl2IkGGR6nGxGJrFJEHQlfoTCVaPxXKQsSJ+TOm3dSNQfXLb
	 g/Ffeg8KKwSvm6/k8kJv6LcJOr8MTJ2KGZorlBGGaug6FrpGvvJGe7sqsiDL/Y6P66KaH
	 UND+z+/jcCGXbBt4w0CnxvRkoq9ZuSN7BWrquP7gIIg42quSBh4O6RQF7piHJzto2xxfR
	 vtf8A4EhIvQK74/gtHo8wJQQYvHQ9liYfwYmTFJswK/FQDMHH+eD3vDxHzfrMPSs6UX9z
	 LQVasbhRN0D7I38AfT+LPnorgUg5fXuGLa5MIJ4HvB3zhm97A2JgUKcpZElMeHrIbsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="agNQAD/o";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC09C606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC09C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agNQAD/o
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04fab527eso29085495ad.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643724; x=1797248524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=shVNx1KtN8rMJqOepZNz1O1WQ9fmfTA+CXjjrSFDBy4=;
        b=agNQAD/ox0MOBn+qDiwjJOIbMoNeKhN9aTBelCi1YP+e3kjqDUJwLExn5/tCu2MIAs
         E6hjoF4zGrbxoZMhByFV1/ZVG2KX8ayXTFLoZ7WKtzDaF2kf0bz8cA4cm/0KmRUt/+Ev
         6MX/ZbYuCGA+4LwuTKNakJKq/BKu8c6yFun6U1b2zpHprB0o33OYQCKbMtEyy6vYF+Ba
         NSvXbOCioyQ6LVIiKMQS15C6m41l05to/FxZ7r1RzsCTW81il92TWvM//2CzUAH9y2XJ
         pkKRJ90Y5wlU6oowcA9/kkWY+L9O5T7i//59xk6e4Gc0UMoPoFWHxv4lvjIAMmofGnpZ
         Tgnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643724; x=1797248524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shVNx1KtN8rMJqOepZNz1O1WQ9fmfTA+CXjjrSFDBy4=;
        b=2oKOifdXUfaWf5JB/doAbBJhSaV11Jo68oD74FDZmSrn9Le6gzbeUVNpLjDEJF3rBO
         FrGVbnlphpw4rXFNEpc2rV7KhAebQXb0Oii6uRLnnguHRaurnqVRslIO6m7YW/SK70ev
         eTjhT27095RxRhDV3J/u7ZMbnmhNvbwml7hVeAnKKEjO24igWKoEezkg/t7twUC52cTP
         OUzKNebT1iK80KIvgsAgvamQRMrsRILvUWmgXGC1h4UmScabfMeF0UadE+vYvvQcfkFY
         11UXMVmo/szcGPIZW5VjqV4L9tXAt54+VYkGlaP+haXYrtPplu4kpbbAlcsaM8Wu5S9O
         4WTQ==
X-Forwarded-Encrypted: i=1; AL+hErHowS0x5WSJitWcWi91P/OKUn6YtWOTHR+/H8GiE/MWrFtYpay9nHQA2JaZhZrMa/60kTdbwVASUgc5xQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHArSyGO9TIjUgLR3XOURd24sjLfyqxxTxkcBN65dHuj79SSGWF
	o6hcLiezT4yWYGEefJyeDYB3jc6YXuvMH26soGMunmXXHIiZv5/7AvhY
X-Gm-Gg: AZFdTZcQSctnfY6K2z80DBycotyEXQ3NvWy1tE3wciKhNHEnDAupgGI5AicJyCrz/kX
	cJtL9MXOyaElCSVV+891OFAft1gwmDiMlkidvUMWWYRez4SrnBhd+8auUNHz+45pPPuwsxB4nSv
	/9Z6GoIQWOV19RPLCOHgnJ+16Ir1nSWTfjx0sqtAEc8l/3XX+78LZ4rX/U97oqqGHerseys/qwo
	vV3DyPxgjQPdPhUMZfNZLd6ICOivtTFqCo22SLz7kLtETB65ksFdl8smh2Lc1Xg3sUGLKTmZp/g
	GPHibPCK/H/fpnrMxkUwDBr0EhEe7GgHi+nHUq2S0O/jWuB6Cv8XxZa0f1tOYGLRRnOhtDmqaoH
	fjL+1FAdeuO2ZJFQrbC9JUG3S8J+k8palJxcPOWyCPIL8BdLuJcq9Z/pqg3ZGnM+x4ooI0hF6eK
	bEFGwcoN//AZKkTmPJWKZ6kkv3fTn0HoT98vGR5XrqS+r7F2Dhmu2Fja4HKzhFSuZbfAZC3Keuc
	VobXG2eLzB1o1uheCaW1RreJO0gK92W9iSYHqhQ0+6UjhPGPqdqgGmtQppXM6CNygJgsJAI8Ybs
	GG+uhIP2TR3GPmaIeBtgOHX8E3nngJzJ4uK7TWuXhSxQTs6zwQRR5+9mHZjxQN82/eajLtaOGM8
	Zhe+RRwJSmtV+9wY3RXGJjyWF9Okk0bOPAKOkXi4D1k5tIg==
X-Received: by 2002:a17:903:40d1:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f1ba22990amr103662595ad.56.1796643724048;
        Mon, 07 Dec 2026 03:42:04 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:03 -0800 (PST)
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
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/6] ASoC: fsl_micfil: Fix runtime PM and resource handling
Date: Mon,  7 Dec 2026 18:41:37 +0700
Message-ID: <20261207114143.491580-1-phucduc.bui@gmail.com>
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

Fix several runtime PM and clock handling issues in the
MICFIL driver, simplify probe error handling, and improve
error handling in IRQ handlers.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (6):
  ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime
    PM
  ASoC: fsl_micfil: Fix clock leak on probe error path
  ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
  ASoC: fsl_micfil: Simplify probe error handling
  ASoC: fsl_micfil: Use devm_pm_runtime_enable()
  ASoC: fsl_micfil: Check regmap_read() return value in IRQ handlers

 sound/soc/fsl/fsl_micfil.c | 96 +++++++++++++++++---------------------
 1 file changed, 43 insertions(+), 53 deletions(-)

-- 
2.43.0

