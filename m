Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030330;
	b=Y/5KRwnYY3AL4RfyTgBunUBTbyDD0bkGEtOHymfwSzFYnNSHc2kIaXqUSO8i7+roJDaN
	 aZWTm5eRs0soLFi1rK83yV2E8KImrZxKq8wWynBfpB/d6qloheW+DzGogPnPOnSWunY6e
	 4rZt4gIVRTXHWzFP8suEitbblvDC2iA3rpINXU2drr2HNy952ecjeJzC9fl/Ju96g6KWH
	 6uTnuwPrVcwAHuqI/1mEA8Ccmz+A06lmYMAx+mskShQHuFLG1Ow9QYU/w/tWSOkly9iwp
	 TWchVDZ05STx9K8EU/RJpys6Gww/1CzJLPpwB0M9r/8b4lY6ldUJFBFZdbajAD84z+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pGbtpo2lFfUfNPkKgHVhs38UDL+zLJMVHKam8yBkoug=;
	b=bF/gMZBycnvCwtV7zBZ+11xJbU8GCC3B+h/AaSU80I7eNg4CProGaagI9AxGaZ2Gthzu
	 lrhlSF3OrKqacNgLxyhsj9Ba8CTCTXi2zBxnjpgNaK4Zy4H63CzHZ/8yRisUrWf27ETws
	 Wr3QhGTK1XhkQbE1LeWaBcxETMx6gd0hKAwWk9v81Kci5PGL8BfT5AQCWCTesFKjhlfGI
	 1suLVFIHp1vRTA/q1Dzf6GlcMSHn5BssiULt+1UPhXUpAe61nzZFfUSDW0jgw6yJshDhU
	 9a163LMaUWYDoPzjtFEe7++SpTo5PSTMoNrHPUqR/DzgQ3yVs50kQkZzLonFGqdukXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UhOISk6X;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9218A606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 12:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9218A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UhOISk6X
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1090532a12.2
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 04:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030330; x=1798635130; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGbtpo2lFfUfNPkKgHVhs38UDL+zLJMVHKam8yBkoug=;
        b=UhOISk6XOaeXa2VvVSroyjORaQoOYSfGsWlTJWLDoRbl1tiKZx2p73E8PIgLk4Bxk8
         Wb18iNaico81REEP6nAdtYGkcabE3VxuN9Wurz/xUovpUW2KJuf12wFRMbglNsa+YaNf
         Lz76ZB5uQq4eR2EMCaegcrl1rHDLrGwRF7ugLGvsZzmS+YetBFHRBXVZKd2wXsyjP8d3
         Kp+wnn2WDZUhv65D150r+6GgV1LuEIGoOkrviFJG9PFL+O4F1m46MBmQeTI7ZPzYwOuE
         C9PVoRPK9z/sJIktTRNC7H4l51Iqgpy1baOA346KR4+7mPMzwSlTU1fjSa3hoEqbxY/d
         PwIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030330; x=1798635130;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGbtpo2lFfUfNPkKgHVhs38UDL+zLJMVHKam8yBkoug=;
        b=RHiifPxOqTH61zWZ2KWvd/i2p5YWrJvbiPLahpMYu1kalJ5VTvAoDZ0OH/dEICQsR9
         Kh16SJAbRcpw6Umtdw6UeQ4Ojg2mCd3u3fgZyeS96haVdOg7FQcIvAlBXtbbx9Rw1qtd
         AnEhIh1vVzI/mhZ2Tj4eh8cMu8j/EYVIXzFAAvTD/6o1u+HdSWqACyFxW1dIKRJPrE1u
         JBwRYFHN+tvURtzX8gqrQGowz07deUwf0yH6o3de27OjDYzelw1AUmBhhDW5XPDP1B7c
         W5S67Lg+sfGPFA54MbnmXgYDDhZXGcqH2lgT1R+88Fn0ckMx73Xnm42SLRJAz3ifMv0M
         sN6A==
X-Forwarded-Encrypted: i=1; AL+hErE/L+kQl2ofTz5msNYEdbnKa/W7Jybj6py5lEICWVZ2fKlWH5U21qNIymH44ROksq8SUKUWsZGnWoPcvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHU6T/ElPJIcxF6w0/Bomi/1L2f2qvQZiNs1sz1e3BfmpOJYVsy
	2CeTT4cJ8k0SXcxGH6hkcsKkTF6uPJIE05CcSMt2x4f9T4m9nUE0gUya
X-Gm-Gg: AZFdTZf2lxAGLSVs5dx91MjkbEi2Q0qqQ1hHpGrsHZIIQTzHqyn28wfDKti6J1iTe8B
	Pd9Qw8y0YsirMpuv6O/4QffIGa51VtAi2GcrLQZWGoK+EdxtTNAPaxt7z//m9ywPpAvUWUTs9KX
	TSNV/sx3FG4IKoXj0ljdMe8bAmdkTwQxHz1e7tK0TZgsDUXkos6KLXyJx9Pbvq0ejRN7TCvYXnH
	mu8UAMqr6Z69kKkkhEbiDd+0GIKdA8iKpSdJ4zKNVNwURx+Tvoq9dGMllQ+2j98vKvN56Cwi6UA
	Lo660ZgQnwK3+JSBBKevi+tZf0cfUd5ibUAdMRnnitNLHvJj/CCmm606fNUTRXPl/pF0qtkIns4
	jrErgsS7zhmgKMdJMkNdjHF67z3Lzwi4i+VR1DuetNtVY7GwoO/fRFSFMcNf90AXg0nxQn8N8kl
	clIiDAmJtalNfTaTLkOLHKD4WJa+0RS4jpQ/0b4J5b1Dyvr91/9Oz7sKC1E4RP+fqkJgdvD4JEN
	cycjnrJUSnueDbgQBPZ4eNhHcmEQxYUqoaLP9Gq5hrYHW490ItVyG2LQHr2D4zt7QFRQ+uaVh9w
	FlaJ/RqSWwuTsfyJNbg32qeOZ56rHIZ+DNtFevM/l5UJJ+/w1SBhgVUmZgPHIPlLV0d62iazsUW
	GlQaul2gN4nuo7GERAXokFet4eSn887RwFMm58QBYvWpY55EhNXHlB8qhyFGqtw/JAAFoK6Y+K9
	v9UxZSycVu7AN8FgpKuVpIShqH9w==
X-Received: by 2002:a17:90b:264d:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3bbbb4a1550mr4105885a91.13.1798030329788;
        Wed, 23 Dec 2026 04:52:09 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm18758346a91.17.2026.12.23.04.52.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:52:09 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: rockchip: i2s-tdm: Manage hclk with runtime PM
Date: Wed, 23 Dec 2026 19:51:59 +0700
Message-Id: <20261223125201.4888-1-phucduc.bui@gmail.com>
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

This series fixes regcache handling on resume failure and improves
runtime PM handling during probe by replacing manual clock management
with runtime PM.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: rockchip: i2s-tdm: Restore regcache cache-only mode on sync
    failure
  ASoC: rockchip: i2s-tdm: Let runtime PM manage clocks

 sound/soc/rockchip/rockchip_i2s_tdm.c | 72 ++++++++++++---------------
 1 file changed, 33 insertions(+), 39 deletions(-)

-- 
2.43.0

