Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279688;
	b=pJMUhLDc94yIMYLBW9bn+xq+B+T//UDY7NLIf4QoS8y3Dz6pcF77gJX6AZ07jP9cEWGC
	 ugTN188wHl6UoKA4gH8anMBI1PNWij4HfhyjlH7oHnJVmji5ZlY/kxfpyGORZHrVqzq0I
	 dhEtRHXcwtaKnd7KWWtZL/OkFIYFEgZptqBd2Qsn1OFwJ3GTF7dpAd4KAFz74idGAbFhe
	 beiO6/uFZJ3sQYOgjWMpHy6+K7Gq3iOzbnfj3ci7wiyF/aZjq61VT39ioMYHSxdJ5T40D
	 0kkV1yYFeH+xh5UfxFdMVX07yBaEIVpEQLuS5M/FAVGTcfUa5YxLnlHF/BGdAG2qRAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QsgeXp33niyUmVI7oeRZGP698yyUj8WtFTRds5Uh0RQ=;
	b=Hl+8tguLGFqPZopHrhoGVWCNU5wLagoXJk1QP7G41QMi9djEWdDSWXtgHLCcfHT3Ys0u
	 BTZVz0ICmOfZo5bq173rx/1GXa9aUpdsdkvdgAqD90fjp80VI81RvdTBEdKHdIRcxYlwx
	 CXrLybaqcCgHm8jurRLBQy+dkClOvwQibhxcDB5cMSw1goUMcRQ3DeMRQ2mic8cXpbLOr
	 9LvUYz9ELkGdMbnJdIxEqutFcNwsSg6SJwGP1sT7yTk0OEuECKpTrKlwfusCdZAmMmIcQ
	 RAEHghkoJ9O9TLowWRbJAlCGyMPzwQpoq0A80tZLi4lEGHzlgHQkfD+NCUrmii5ifUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Gj/6OOqi";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DD8606A33C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 06:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DD8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gj/6OOqi
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2983037b3a.3
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 22:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279687; x=1796884487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QsgeXp33niyUmVI7oeRZGP698yyUj8WtFTRds5Uh0RQ=;
        b=Gj/6OOqieorq7AbahD+ZOQn76id9Kx/ccc8izbnQ8xE12ql51a8t0Vr/+VItd+Wp8C
         SZPlYIWgNHjewlSYCMOv7UWzZ5jcbsZZIi3ZLA6a0Gj2UIcNJwn+o/VjAj6d0JsJq6VV
         6hfSeyjDmcJKuzXEdq1K76MlvYQ0LBMjeuvCFbieIJ9H1dCIJbQQa+0ujrlAxnc1pv60
         +LNJPKhXImvmIrYUaIGoks/hfgPEtmyEx6/bdtnJHpbSKY5D1s0VwsaPnh5CNU33LwW0
         lMC2/nCSLDsNJ4w/XDEC69Tb1EPBM+SYRRopDOg3WqYDSsmhlgxz0C7vdPfKQoXZZdCP
         ENFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279687; x=1796884487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QsgeXp33niyUmVI7oeRZGP698yyUj8WtFTRds5Uh0RQ=;
        b=Q9Oqi7UViv0+rHxc1gArSZTTM3E/JKWgzrsWJufZlZ2R3GmK+4Oo3Zx3156ULyF/uv
         xnDOxf6vm+MaZWVaB8CJylXosaVE2pxDNlbqYEHhnOQ0/AKJtJvM5pdK2ugLfBrUChQN
         KLnhBEbTdZIqXGWGTVoJblpzsUyzvZzrnm0L20Ql/EPo7hPYxGiJla4HJsnJ8zK7PbUa
         FjvBF/dbONVZlZVJw1FGqlyCGJQIAH22FwyYIcMGM5mT52zDtXabHv4tnUVPcF0liHKZ
         us7iWHVoawlOOokAlHzdrnrFuuj53n8z67cpXqF+5DiFE6kPly3kd3yCF6oCrQ9CluS9
         ZHAA==
X-Forwarded-Encrypted: i=1; AL+hErF4Plxzzhb0DP+TjvQk/aj2BOC/LzWT90msupdtvyTnjOUya7wgqY0HcLS7Fi/sCs8O0V7kA0fGti72Tg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+TzvHUrvm6LCr+u5QqtH3HlwxnqE7E0b80xfrv0brpMOct6/CV
	sXayWudhMJp3Tz2LyxLeVXc8mmtWsKCfH5fvh32w2xzV5ZF7/wvt0eMY
X-Gm-Gg: AZFdTZeySBEwPmUiuSml8NnHbMAnTatZ9mNpoVjfGbHWWyeGStDD9en1THLb6zGByAC
	/RlkYrvquU3j8Ne4tJ6+q7Dt0KyldnqTBHljhyltOtikj3Qqc1j9bn6CPwes1LIZJkjcU/sXqiL
	r7A177+1vuJTELjIEWYH9ci3pHFkKJ79WW50V8f7Kl0iWJomEBRp74fX1rCy7B7NlGhjQNZ06ox
	8cClfWMkp1ppsqPEMufeyxeAaxL9uHmUnx2vs5yGj04bx/D/tDx2ZVmYq9xF5ueDZ3X4Zrg/Ijn
	V9fAY9u1GUOIZDz0CDjHJSeRv+iA1sKMLdh2dCWKhFsOr7qrGD+5LCnamDI0LjI/EFeT8s3uFzz
	KBg98QXD8ZfD2tI3vuskXd2l1Ho1VjKTD1/YdJyDjGVTad70C7miuLzTrg1j4LcFxBTpWWJlPJ6
	mODbKsxSDfd3tTKCDPv5XHT8C5ZLQRKAU/ni/M2ZDNgIiq7SuoGABv86SZb7C+4rwo94unAuWQc
	QLwJqhOENJrRIfV5Q9J5L+JnOfw0lF0Jr4w88XhQZK6KFcAGnweMKYzXbxjGI4YOyB9gt6lDF9q
	P8Mm1ZNpfNbN2HIFRghUfvfhx+yqkgZc0Ff063hlS1SQV64iXibu2EldxcC+coW0HDBCOulu0Sy
	yUXlUlbz8SqM6hyVe9cvs0lQ+TMiiOSZJ+SFyUnO39uQF7A==
X-Received: by 2002:a05:6a20:c791:b0:3fa:162b:d209 with SMTP id adf61e73a8af0-4014ae820a3mr47831830637.15.1796279686729;
        Wed, 02 Dec 2026 22:34:46 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm22767820b3a.54.2026.12.02.22.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:34:46 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	linux-sound@vger.kernel.org,
	Kees Cook <kees+treewide@kernel.org>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: bcm2835-i2s: Fix clock handling
Date: Thu,  3 Dec 2026 13:34:32 +0700
Message-ID: <20261203063435.13517-1-phucduc.bui@gmail.com>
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

This series removes redundant clock operations from the trigger path 
and fixes error handling when enabling the clock.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
  ASoC: bcm2835-i2s: Check clock enable return value

 sound/soc/bcm/bcm2835-i2s.c | 41 ++++++++++++++++++++-----------------
 1 file changed, 22 insertions(+), 19 deletions(-)

-- 
2.43.0

