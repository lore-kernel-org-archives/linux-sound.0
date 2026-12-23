Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004367;
	b=zxe7FBlCFY+W/H0ntMzbaJd5n5k4InjksVVwUk4Wd1ZWgl6St91uWX/aoWjFd0pjTS4n
	 fs3oVuyzUCV14GlVk1o/cJgAG0/jFIFGlJ7QYK5Vm3FspjKpEiaioXwzQEAnENgLVVNDB
	 +qiRetyCGxMhd3VF1b6VA85nYUC8DMpHEuPy7W5nDtM6x+J5B96ftBMVItMCesUrhUF3a
	 cjdxoDGi5ZuhhABnq2X6djdKvRWCqeBFe9iKyDMIqw9kz2KoQ2du6iZ53LgofLll/Hg3G
	 8EsuiEPP7x1qJxb2lKGs1MlXnM32Xrzw4QR6lONgzrMdvZ0JrjiMKfFiqwcEXlgCL2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CpZAATHXsoQ24pF/MdL3kO2dQiV2EwQRuhLpoRLQWjg=;
	b=T8YZbmsoNbPX2iAIFL5Q0VXNMGaBH2YdXZj4Ms+h6b2Aa1nci/YiQ1dBjiVLjA1MjQtO
	 Mh1YLX2E5uawXoXfWN4GZWZwidTJfYUSEZ25FUJixkv2cZwaivF0VwtWygKR8ni7AJ3qo
	 nzHljjBpdyW4S4HxBL+oPEbBpJWWkntLD/hGYFxrn161qzLaYDpLJI9JFgdKRoRRICqqH
	 C+X38e/M7ifzEMbtu8nT8o/rJg50OLW1H+h8p+0evsaWzk7McBaCQ3jhGo3W6CecWkaZ3
	 AqXkQ+F+iSZougNLs6oqFow57YPjdGLxPdslZQS/EIyhBIF3hNc2lszze/AZZbZeb1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yo3BB9Ib;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFCF606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 05:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCFCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yo3BB9Ib
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so750710a91.1
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 21:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004366; x=1798609166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CpZAATHXsoQ24pF/MdL3kO2dQiV2EwQRuhLpoRLQWjg=;
        b=yo3BB9IbY9sKpTAfhEl7n8hIB2BG5XTkG6M+q1vv7o26WHl0zsoLkQitVVcyfMCIlO
         k05iICrUpX3ZL6yk9Toms6iNRc533aNVpxgHATQR3Yot61rRobr/Z5jr/qjbHnufJRDC
         /iXBQwceISQ0TvCslMEyR8gotcknhx/br29NdH5lykUoo1Xemj94MF0UVdc7KRhptIhq
         wLZJ+wIzVvnGuLnKtXz0SigAljfmigcVkB9ZCyyp0gv/ZCCqbpvrxj5t4xAkWb3h8Pi4
         BWwmWEUvZCE3ofRrh8ekwNs82sAHW/D7ZVHln+um4biaWtJLPSQxAS4XIDP53gF1xtt8
         spNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004366; x=1798609166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CpZAATHXsoQ24pF/MdL3kO2dQiV2EwQRuhLpoRLQWjg=;
        b=tP3a6jF/LdL6gyXHdWsvZ10Wd9Pi3qeliAilM1zLCEsl/FOZTxsEkgkmFoUltF2afV
         fRvm2IqE9f2suvVfwPNL3KMLbtVYtiKxS7DnJSejWAupJUb3zFGgzbxfqp+ZoaOL7bUV
         dQPkc8bGvxF8wIW7BNKhIEsUrjpE2pE7g4/+Acqob4iaRsk1MgZXf0Oor37eQ9BthUAo
         dg7dyYuuD5a8x3iSaIlFQT7j8Xzsx32+7RZcy8U2p0PJEVjbKdmCRAoCjqUc3yAa58Zs
         2L41F9KICRa+AMQ2cFpXsV9icYpqlj8d/iizULE9wunzyhUR85JLbUZf9Fvv48KGBvy3
         9+tQ==
X-Forwarded-Encrypted: i=1; AL+hErHA5dXboXULfEuNFjaiJ9Q884K60Y/suxIUY9NWlERr7VEQOZYB9G2j69TWBaMGjB9RWNtUmF/0F6OmzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGDpfVGH85ggBa+AT1SrQG5+qulQmn+gDEAefOGgATx+0m6BYUq
	lkVYkokbMN579ZGxsH6WQ18bpMIk8ORas5Il+MKKNvfPcLgMyu3ywjeE
X-Gm-Gg: AZFdTZcaaZPj5XURYxcN1gIcKLQ0TWsbMrmyEkDFMIqEHCmLkYmTjQNVYM28PghwyHi
	V8cyN7VzYR6qBzcKLlE3APrV7qh9kYCcamADC2VR85FPIYv+t9fae4EBDcyHzmoze6XM3uwGS6k
	19dv5fwg+gSbCbyeZ0UCVHqszR1zR40XaQD0TEqN6Qa/IA/y8Nc9lOrXs2zguk6e8/Bm4FCAHYc
	xlsj/Di/5x2ZNkjhoZCWqB16Ej9FFoJaOBnidc80lv9RpUNK2wgOXqBWvJPXY2BP1FIz6ZfEbJC
	28WnnJNNQZpMqXM9o16u+Ef3g/P/I/eB4FUVV84YdVq9lmu8ol3lSqd1sFWdvGQfbFsFUWD/+pB
	z/EW9zoSIcaVy5+dNbibZLzjhJd7OSwj1pny+I0tSBHczuZJCcmNYdZxa5J7LSsWOO1NRLQTkYF
	uGlertPv3fEOkCOO/V01sBvyYC8FwR2F0Swdxi2MsJ2l7m2RnOoA1Xf5yLsTJ0pE7/WOljx6BsV
	bJx4iuK1x7aXhykYCq2kQCNRxUrsBFaRp5GwBYGZ843ratLxkllouZK1bm1nG7DliquIHx0oPno
	xQNXbHMmYlc5qLecE74Q/1zDZTg2H6ypQCxxqN8RvsEgAOT2pP1Z+64cILMWDEliIflkMH8n8rw
	Ks9ec9Zd4L72OSJJqhW+HS6vK3MV05XCF7/b2afBVVTUk14Zm1OdwnioMLU0MLprDxw==
X-Received: by 2002:a17:90b:442c:b0:3b9:c876:eb2a with SMTP id 98e67ed59e1d1-3bbbb4b918amr2639372a91.23.1798004366058;
        Tue, 22 Dec 2026 21:39:26 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm21017520a91.0.2026.12.22.21.39.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:39:25 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM clock management
Date: Wed, 23 Dec 2026 12:39:02 +0700
Message-ID: <20261223053905.184995-1-phucduc.bui@gmail.com>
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

This series moves hclk management to runtime PM so it can be disabled
while the device is suspended, reducing power consumption. It also
fixes a few issues in the error paths.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (3):
  ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync
    failure
  ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe
    failure
  ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk

 sound/soc/rockchip/rockchip_i2s.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

-- 
2.43.0

