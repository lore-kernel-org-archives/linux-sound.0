Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456486;
	b=jb4s6FKsnHgeOuAfh9Cq1/rSfF1iI7fhhhbqZdgaudnvXvqMmh0SKUV60iOHBMNFHN+0
	 6eqa/SsRWZ/YWMCdD1T8Q6hOt/1QNTDI3Ah/CcbXaZpHELGA83nzKGyV+i7usIXo38Dls
	 vI4X3oDxP9Z2bWWuFMkIZvu6+jF32sj4aTer6Sn/wE7WeRrEXB3v+Vk3vJ9cQL1js5GuX
	 eskmQEejkKNfcQLPgyuBdjVVKvtR2EJk5g/9A+lH0TpTNdXFf8iPTwyfmW+SMdNM5e9TJ
	 IAF3n2hILvpp0ZEHqH9WOAbOo2p9+HmBVXgxDEdDLlU06vBVHAS+9LmoKBe8Og3STAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p1ci/0lIgmBmsiCJCwyz6PnmgkyYtlUQkwE5aJ4McDE=;
	b=rBJ2VEwcOU69oi86AvQ5QdzZYjgXBQnF9H2pC0dPpsgowuIgWWMK+Orzs8S3ZvHtUvoa
	 3wYbs36ORoSlktKW7p0gA8f9qoYGXfu9h6nGKbv/74zLsGu3ppE7XelwIiqn/lCxw1Cua
	 60c1ZU4eUP6SeZ3hseWh2Ol72r2n0DgU+gkeKRJRDsbYnWknQ2cut65XY3vb6sv4HV35x
	 LvVvXQ+mwD54e0cttm/Ewuk4tq3ytUTj3rp59dc5g30LIzgKPUjxS8/W0tpkpXotRASI7
	 BbFSLhIHF7Gd0TRR4CWnAv2tY9e7vuf6bTAloBPNwN0TOtaGFSaBMQnpQ56a5fpPvcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnqOQU8l;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9456606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 11:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9456606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnqOQU8l
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so3583374b3a.3
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 03:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456485; x=1799061285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p1ci/0lIgmBmsiCJCwyz6PnmgkyYtlUQkwE5aJ4McDE=;
        b=CnqOQU8l/C4sh+p1uI9+7hHNIFdY3hGUMufvfv1PALTKm2MgW/y+xJXEe33rPOOKcs
         iJkEMTMBMv0kGQOZvU7Q5OpuU3RSGL7r0jXQ4wyIgUCoc4xAUlIxMJquZd7HTYbsRu6o
         ALwgBvHaDA0s+xM5J2v65keiJtwG/bbgJ6AqKN7cVMPq6V7j+08KObiOMYCnFZ0o/j7d
         2dfikno4ShMScZOmbY2+nZ0kvlkoRmI0gLiYvwMK7SpzIAYWVL12t5iffFIdc/z336H2
         1DJJNFLoGGsI99KfdpeztAUxznmYGE6lDwCvtgJyOLM+ebyzcEzMmAiGqzqtrzBQsaao
         4u4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456485; x=1799061285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p1ci/0lIgmBmsiCJCwyz6PnmgkyYtlUQkwE5aJ4McDE=;
        b=UI+N2YwZZk0zEvXDPxm8T8vEgR+NV+j6+PAJLI51kch7k4fCEC/Ll+bVn8PhSMZVvy
         jAxifmnUuo60EJ2J1Lm4S0gEMkuIITEOyeTBlxTki6N6DXXgBShOzeMQazkBhZovVo0i
         rMluf8+KlMOzVqvJTiOighPmmLrsvPSIPZ4R4+9Y2GUyYXN6e9gzxANCvazaWETO8Kg/
         0NnTAXW2M4zziygdCpsBQ8l+AbvIJ8cFvqw3cuZLu217CunCaeYMZfnDzAV6YdUkTc0y
         ETD0BI7R23prCAT7bcfVWidtsZsRKVyNLQjWLvKHHrcLfP5btQTVub+DdQRMSHSXyQgG
         9g6g==
X-Forwarded-Encrypted: i=1; AL+hErGnLw8ht95BY98pojupsrYeqdr60xq6BQGuu+faWP1UHi01Ciq8FeNcegRv5MtfrJTz+uCD9TNGv0srow==@vger.kernel.org
X-Gm-Message-State: AB4q+uGl/O9/ChvppqVKtnqTLeovdXDz9J7EU08TnNHtDUNZRSoSPZyd
	w/BrB/7t8Gzm6/d/MnrbeaeNIfUuus6TMkn8zy1NF9WWxxUAx5uMaAVd
X-Gm-Gg: AZFdTZe3TXg4hKE5SudZgNVQ7vXsXb9T9iJjET37LGeSLrTInvxmsG/WzyfQVD8wZu/
	DT3d4Yv3m2h87M4SsWgTboW32KFdTLHyJI+7aeKQCTOrgQb5vQfCJZXvDbGlOlfjo6WrwBXdqNe
	qSAjZQ6zHWvImcCYjUJTepulKGLiKnI1GO6RJslXyevlrFwz4NLRvimU6oAe7apm9g1/eckTUvR
	1QXeR105V4Me/zxlO0Hsf9uCf+F9s3BEyU0Lj9WTqteYAZBInoFFH1e9KFgIGv4Bw0lByuACstn
	3GnyS2051UTudLBm1s7w+S7lHSiSPLDdzOL3HWexyge70wqlV6Oy9wD5oKLynk6TI4DZe3hcsGr
	WS5UV0kq/OCIQ1aQNk9d3Z7SJgEdUJ6AQSAVCRuHV79szYHjhy14/m3GYg3hbcNWgLEnAKOHJT7
	MK4Wsnzy8b2p2h4jz0qT5Z2EA4QiCIADsLMjFE99ZpIp2CX/7I46mlvtbqlxJA9SvQOVQ99eLMg
	d4HA+9vaOOSJtkk0iaEOYsQ/PfNawoVclFFyCoU2t/JfEsuc0v4r/qO1egImbCbwzZm1Vh8Kedg
	1poyjiastitjkYPzsPzq3RfYpXAcChwsbN5k+UUZ7zljgJwPVM+WUnpcJwq8osFz8zJeHN8mAwD
	DxUuNIpRMUEet+or/2i313YvTR5PHsxEfBNMffq3g2l45KnYMwByhJN86bAMi9OoQdg==
X-Received: by 2002:a17:90b:4a47:b0:3bb:fd09:9f0b with SMTP id 98e67ed59e1d1-3bbfd09a268mr10750178a91.57.1798456484857;
        Mon, 28 Dec 2026 03:14:44 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm4472905a12.13.2026.12.28.03.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:14:44 -0800 (PST)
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
Subject: [PATCH v3 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM clock management
Date: Mon, 28 Dec 2026 18:14:23 +0700
Message-ID: <20261228111426.153806-1-phucduc.bui@gmail.com>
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

Link v1: 
https://lore.kernel.org/all/20261223053905.184995-1-phucduc.bui@gmail.com/
Changes since v1: 
 - Set the regmap to cache-only mode in probe()

Link v2: 
https://lore.kernel.org/all/20261223125105.4862-1-phucduc.bui@gmail.com/
Changes since v2: 
 - Add Heiko Stuebner's Reviewed-by tag.
 - Add a blank line between the two clk_prepare_enable() calls.

Best regards,
Phuc

bui duc phuc (3):
  ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync
    failure
  ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe
    failure
  ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk

 sound/soc/rockchip/rockchip_i2s.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

-- 
2.43.0

