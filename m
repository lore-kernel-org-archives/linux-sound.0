Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385212;
	b=RlWcUs8+CZ/wtmbEO3aSUxxgVAdBd2/EBa9wXXPPoGZzMv9TNYLnHxOiWscfynbs6tw1
	 QCLDEMDZBZjbIhdr64sRsumFh2AOoh0QEGMY3Jv1F1MkscRL7Pcpzis0ZqxJY8w7fqKC9
	 QqVa6MqOlXHRNBCTQRJfo2F64vagbg693gcYYnk1kivPhbDlHxK1UjDkxE5Mc6a7ZKXJx
	 yWTBYXXDxWTgow8boUqM6djcxuKA3q2NZfbIbT1D02EK6/W+dgJUCD7HdqIw/+9mGvsbZ
	 wkrhaMsUEv2e8CUTuFBhCHdtYMzJLhF/ssva/bIx1oMYTLhAGSUEd5GcoyggYl6mpoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y/OlJKEjwKhACGiVYuHs/cj3OaD5KA8S4chy/cA0y/Q=;
	b=J9cRvKN7KQdRz7J9TEvdO7RRbDczvYEnOPYvG2B9fii27edNmaHSzu7B5u7XbkOMA6ml
	 E/6fwzcyD69ZAd5jx2bhfKgDbb1g+BnZzejMehsWzpqf27veDRSWT/zGxBvrCCKxSXCOD
	 OicV58ZKepGE5PjzORF1CW4E+SHYl6PPnNbQHrLHOoEw4kGMT9CV1XhHx849AjuUQFVal
	 yf/b1b9kv1Bqk4uyipVjGMZM3DANQ0S28JZHE5bDUoa6T5ZB9Z6G1/kPYI0/1t8zcqv2J
	 l/hOOC2Nj+qnk/HD0f4JkYHc8B9PRPajLA4Sh+BM1TfiFCycORjKKDsLfCtRPvA6Esg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WW00a2t/";
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20868606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 15:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20868606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WW00a2t/
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bf3073191cso4326835e9.0
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 07:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385210; x=1798990010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y/OlJKEjwKhACGiVYuHs/cj3OaD5KA8S4chy/cA0y/Q=;
        b=WW00a2t/ewhgvLPDmDw04zylfeKI39YgJpnB54EK65KBevx4hk24B/GnEDkD4BgT98
         DTryUO1F9Och/I9a8u7t93XmISYigbUTNW/c1YyFD8iPNXdkGuFP0LEqw/xKTCvB3sZm
         pkGfalEty0JdxdU6EcfTcyWLFwEh5qbMJavJ0mCPD/MQSBst+beUIThnj2iuXVKCMFr/
         IpflZZQ5x7seGmU5KYggoz4CN8S8bW5o1lbQj6krezrLKxX5VDUKHWSQkn3hxqYsDQ+d
         t788q8XIXjr+S2sZ9Lp10926tihCrumm+cm/wFkqI8EceTTHV/iJLKUtYTsS7VD8dVdE
         mA0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385210; x=1798990010;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y/OlJKEjwKhACGiVYuHs/cj3OaD5KA8S4chy/cA0y/Q=;
        b=fRRHbUhDuym+e/Rao7hc8upNW0ZhiFrEKI9k4th3HMoiAqX8oIwxXg+3x3IUdwvlBK
         6BlB1mZkpTzD8zqqmeObjuoPmG3U6/FLD0nhXJCJsS4TzYy7JSQ/O/xEKDXDGru2ulve
         KW0rntNtBcG3RGdPtLiviSf3buzxhLBlUBZr3Vmrc/1LLquqaJ6vR80AIxUEC+ZhA5iV
         b7kpYj4Wn/1g+eh1Z9F47YkYBx6B/8Z6jzE3uD8zj1TkaATglxlZ7TZW/dU1Jd1k6C+5
         OczJHSfSc8XQkRadqVoFCeniK5OSaFefomSanOZrqXOUCiJCkZPeLg06x/9KaQKLfa6z
         Odpw==
X-Forwarded-Encrypted: i=1; AL+hErGdfHKissfwEJ/6P7H+Yh3Xpb6FLEk7WAHulAeVqqrvoiDnZad8YLoP7YZtn3bsvhOD6refLIa8Drg9sQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWn6myZv+u3H38+FdH76FD1ADwQCL1iVTSbb5VdFQY3DKTV/g9
	CNDqPxBZzAi/38t/gq0DnHIddiTN+pz1vyvXWA5rgFuQfL/j12N9lloA
X-Gm-Gg: AZFdTZfItqoqAXVfnaFgZjjxXsIX4hoRURgMfgH4+zg1OKKpsHiBJ3UlxQXevUzzMAA
	r4jvHVz2cy20e2a3tWVftQE0sKLBtSvmvGORKtC/80yeczq8YUxSxE1OkozXxMuEoye8QyBGAGK
	apsbxKWDcEIfQvtia1FG5WB67r0tIcWBnYBEwKb4qBX+kgEzoVx9luiObuWLS6nG0CLedVxl0eg
	FNCdhECtcP95pcoDR4yMMg34MDHO/8f7P6Z2gjHJJDce9jkBLnT+Vt9IACNo7plbvlgtO6hSDe3
	OzlQeFSDFk1mRbEWFb8sy/OkZ5ChCcjw2QfU4zGiMWCV6oBXjtVITA/OESbs6KF7/eYADiMQW09
	AbXppniHFdxVLBr4gOAkSRjbiTNFuplAMP3HXNiXS0MyLCS6Pi67I7nN5frh7K4rHwePrmkOrIG
	hQTDtnISRYxGd1fHKeeAlxBuJpcw0WR5EoCFqISqRU6l6VyBVV5eO3tkl98satDZ9tK6kLFadIw
	acjMJYQUbX3AUVryNpr0e/tGvdZrho19kIYVBQ8l2Xt9WOWA/88P1Dbd2Tc1Gz2z4PhAeMhn40g
	8gNpBqNbNR1KBZcl9P6ndNX8yEhAhMleDv5o3JNWT7DHQty60p3/eM+iP7wYkgfA+ZClZM5rNvb
	ko29P0QVkmyUtiW25iimO3Zt2Ha5FbgBdSQ==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:c227:dead with SMTP id 5b1f17b1804b1-4bdcf8c6e60mr300671905e9.15.1798385210451;
        Sun, 27 Dec 2026 07:26:50 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm34255060f8f.15.2026.12.27.07.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:26:50 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH 0/3] ASoC: codecs: ES8389: fix unload, rebind and resume
Date: Sun, 27 Dec 2026 17:26:28 +0200
Message-ID: <20261227152631.2812750-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Three fixes for bugs seen on an Orange Pi 4 Pro (Allwinner A733):

  1. The codec stops answering at its I2C address after the sound card is
     removed, until power is cut.
  2. The core supplies are left enabled after each removal.
  3. Resume from suspend fails with -ENXIO.

The board needs A733 support that is not upstream yet, so they were tested
on a 7.4 kernel with that support added. That kernel also had a separate
fix for unbalanced MCLK disables in this driver, which is not part of this
series. On the sound tree's for-next they are build tested only, each patch
with W=1.

An AI coding assistant (Claude) was asked to bring up and test sound on
the board. It found these bugs while doing that, wrote the fixes and the
changelogs, and ran the tests on the board.

Alexander Grec (3):
  ASoC: codecs: ES8389: keep the pin pulls on power-down
  ASoC: codecs: ES8389: release the supplies on removal
  ASoC: codecs: ES8389: write one register at a time

 sound/soc/codecs/es8389.c | 35 ++++++++++++++++-------------------
 1 file changed, 16 insertions(+), 19 deletions(-)


base-commit: eaaf7f79bea5c7341e435014631eea2bdba91ee1
-- 
2.56.1

