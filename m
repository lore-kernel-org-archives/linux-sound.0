Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030277;
	b=L29e75+YDPfjraBz/Ocx2hi2+stDjpB3+BiD4/QNURmYe6u3TkiUoh31YZE+Va9rSAnG
	 Jts+F2xJ0U8hl9XCuZ07yV4NcZv1wHXd4FJOB2U86znt6srrc2Y5l8rSmd3HrCGK7Nt+f
	 OqRzE2WTN5S7wqCylYBG6bTMICLDcjLvG56hA8Bl7okso5aZ0IkqAIrNl3n5lBD8M85LB
	 iYu9bVvaKmsOX3c+070OXBNySYLtR27book/cGEt+F6nL5zINKidludnAyt5IjAq6ONR5
	 No0F54zNXOiifu1n2PEn0X2/kKwyhAUDC4fAbpDo90jI70jIPzcyTuH1K8R46a28Avg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3K4gIBklSZdHn75gB/cTJ3VrG5K0oW5jE9O7P7ztNxg=;
	b=uRctAd5pAgVL0qr6hNKEoQ5nAeyqiFYazMIKUmf0YxH/j75H17KUJqNsH/8vfZydBU4c
	 o/xkBHceM85ht1W2kwEmBMPavSTVNb35y/c6gACrm54BzKCM0WB17WUsQawTxRRvCjUsf
	 ofy+W88IsNETngMhbyQYbY+1vksbpsqn7pyoFNYmhvPXxlkNZbl/5wen6VvSI+wQvUG6h
	 lSiusLojjKRGR5C0wiBMXBztVzTFycv5ivq7tVPXpYP5Wpabq79Y8FaHoBsj8KJKm1YFV
	 Q1LTqwBYzJEeUE0Nh11zXfT8fxbavk1ZXanNxaWuPRBbi7OvPJiNWU/gTCqwiE3BBKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wnn/0K0D";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02803606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 12:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02803606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wnn/0K0D
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso3212693c88.0
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 04:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030276; x=1798635076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3K4gIBklSZdHn75gB/cTJ3VrG5K0oW5jE9O7P7ztNxg=;
        b=Wnn/0K0DiEvVKlEX5B2VpQd+iUxqg1hbbWDoTXy0J6IXgFRGSIntwEvPYpKlkkNAXb
         2F0DIPbdiS6Pc/PdYrNd3NfgnCSmLxZFsl1N3JH9N7vfXE/kfZA2eADBXu5ATMaiI0NM
         QcbTtW6jEgDSs4IhWhRZ8LrJf/FCMAFjz7Lnzhxcq4FLoBqjO0vnCUUydNwzz+soKa07
         9KcQNy7147qcU0PIN/5nm9vm+ESOa1j5rjk+OPcdtYiHcnhRXe2W5D/udKtM+2rqHA3r
         UIu8pNp0S47DTaWEX6NwbgPkVPRD+eq9jEwWyzzswdOTBoeXt7iN68yigyrFbF4rJ183
         MzAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030276; x=1798635076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K4gIBklSZdHn75gB/cTJ3VrG5K0oW5jE9O7P7ztNxg=;
        b=op37mXu6VqCHREM4j8xFcsR3adbhbWlgUnrZw0aZ/EKi03JYRvLEt59ymdEqUtPRop
         OhPR017qzoPCcHBl0FI9DGpnhhLeIrmxNUql+Wciq3hFs5wonFd8rp+0JSBO3IVa5pDO
         Ihlh56RVuVzM1/Ood0bMFmDvgwtSv2WHZucGll+AfeuMtLCZg8dYf7nPJ6ZOfne6KHtA
         n6yJwRG5gXS2ionf7llbXuJDQpq/F98ZzXPg/jrZFO1fGEAeKHewUU5tE+XSEWtv7G1c
         uecYqzVzdDhOTyOKnW6fRVbYCd7PSOsr6tiwHz/ngdPeqTFkC4xakvcKP1jMW13fq5uC
         4exA==
X-Forwarded-Encrypted: i=1; AL+hErGrmLF28TeFon//Owxv1LATnRqCxgxAG9sqARA+AXJNWpAyX/ZIlSgdyQa19wFgSPA8ahgi6SWeS0b06A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHjrwJqyVIHgVpaO4Jm00Y8zKuvC933kFVj9+OE7grLv2g+Iw3a
	xroJl3EdJXwTjSF5V6TBQGuSBVRk00VE9MtQ4WaS+FFeJHX48M5h8heq
X-Gm-Gg: AZFdTZdzHeEqYR5wsKwO9LRz3EeW7PbsfpA3p67oqLEcSgTsiWvfCbmvABLGmVqUmfi
	oU1OaakE3hylnFJZGtF9P0us/VzkMWKeqUtky7Oig5Ztj02zTpFJonJnvxQO0jnINcBG4x97pWY
	bMWh67dPbI8/heZHFKG6Up8A9Vwf9I7sCXrqekRrdfikbht2W2/aVMb44fUomoAVC3mawuN+Omo
	ZDZylLyLVgqrnJW5RBiPRemvEVALBL1Y9VBjtCgIK3OojGe+2CNokLInXDpMiOgp4Furbe7fwjU
	86bPwA81fT9EEy6SvU1A9Qlc9iZOW/tu7PlBJWLyGnnJ6IPpfsdCCQ8zWz6ceQ4/4Iwk/Jt+0dN
	4ewm3L1aohEyWrU0PdjrWhdXKmfb7VxnNSZQS9iVJnblx9WS2m3iMuVR9YNfGOXNjQkPv0LsTBB
	pM4y8ZVxIaeTdRILmhnihuKuD+JqElYYQxjdOilePrNiziToUYUbRL2tGd7vpQi2aRYrsvdaxQq
	Nm29ltesAmPZ3uJPcF8MvbjJhasHP56xFmIJNZttVc5TfCUmVHltPIymJONzmvs5kirafNsE8VM
	w+JbH3BYBinBY1GsVMo6y3/+WLOweA7qxo4gSruUO4VuHeWBsog5+ocoTmRNHjkDl7UN7gAd0Nc
	Yk47JRNuSV5kJU/LVM/okO/mum/T49Fsnle2o4iqei+26n/JPSZwXvQwHkbwjc7HY8z3P1CgpQ2
	QyNau14D6t+EEuU+aP38+M6H8xcg9Mo8PuXDIkSR3vzGlWzX8=
X-Received: by 2002:a05:701a:cc05:10b0:1c7:826c:a7b0 with SMTP id a92af1059eb24-1c9b6883cb3mr5296957c88.9.1798030275826;
        Wed, 23 Dec 2026 04:51:15 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm40318833c88.15.2026.12.23.04.51.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:51:15 -0800 (PST)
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
Subject: [PATCH v2 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM clock management
Date: Wed, 23 Dec 2026 19:51:02 +0700
Message-Id: <20261223125105.4862-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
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

Link v1: 
https://lore.kernel.org/all/20261223053905.184995-1-phucduc.bui@gmail.com/

Changes since v1: 
 - Set the regmap to cache-only mode in probe()

Best regards,
Phuc

bui duc phuc (3):
  ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync
    failure
  ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe
    failure
  ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk

 sound/soc/rockchip/rockchip_i2s.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

-- 
2.43.0

