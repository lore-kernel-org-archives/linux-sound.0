Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422408;
	b=ihrPX4pi2afbdBzZfvK1PsEk2zwuErnZw1I23MdUau42ucz+MxgJBaxtcJBuE9N1B2/p
	 xNv6L1o2gpG+2El8HBVliMV7k1ekdtaOkbft3+mL3A3bJBjqF5jlfN1Mb91oR5dk+8cyF
	 cSL71VeLVWaTsmiW6Gfhz5LQYJSSmnR0zpik26Pd85Uqz/N5cUwdAPC48LzKtlF91T/dH
	 C3co3f7F2covCoJOXTHOVYjjEVCk1fXvFZoqjbf9JEL1ZSVBpsWZwFv14yxGDxxLs+oet
	 4WF7m0vBPy9+vVamUqSkX2+6GYkL79fcC4dUSM2VmcDz1GRlflaAUnycCzk7MCWFk7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rWK4SJMxqJMPdLJ6lN5VNTjyJTuTTDFKWGQOZuQxh74=;
	b=j68GJbvX83zfUsUd0m4taR61Fq0dzYp3PTnlYD69ZGyqRAIxABLAMKz4vJYkmPtTw7iK
	 DC+/WurHk2KrpAqzkKpIE1Rzd5zHWd65mARrAlmw0GL+fjjG2hxV/kBukKbOADY22T31i
	 U5dcR7tVcya+g7ADXUFzNy3vK6gjbuFdoh1ABIO2GLQmulkYOU+Y2xzZl4kUlp+TvHld7
	 1buVK/8kji7nwZmolQaSWVgKa1nIFzyYMWUZeRcBaXwL+aMJNY/nh8SpwDs8pqruBT2sL
	 0gvLl8gmsMROA4pNnRs46ERW8DpxpluQQSVTOgkT4tGHQ7MDfsaEyF57/DHiWOUiVSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dh9FmqQs;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A84E606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A84E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dh9FmqQs
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b877050391so1054118a91.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422407; x=1798027207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rWK4SJMxqJMPdLJ6lN5VNTjyJTuTTDFKWGQOZuQxh74=;
        b=Dh9FmqQs5VjVcgGbHux+9FvvPX7tHarGNXRoGPgs/2geimXRn0nUneiB0CE3r/i7oL
         op286ZyDybmYbtPC8+ZKc7p1ZsuA/i1FFYxxp1dj3J8LOh8e05Qk+8T0R3OGwUi5SI26
         x6Ay1xK97jmigmnviJ/6D8d29eqE2KkFFoaP2kspQjUknp0UoocuE+jhPQZXtp/4v4ij
         DTTrmg8AJPx9lnp0hZ7AKl95nLGvhBx21zAM2leFeWI0bn6Is8YcqvEi9JqtV3kWlTx2
         f21jQuNVlispolUnmVHFM8MqF43o214inZp/NbrZYUuY6Nk1VPvWQFVMsYnqQHaiE0LR
         OrFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422407; x=1798027207;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rWK4SJMxqJMPdLJ6lN5VNTjyJTuTTDFKWGQOZuQxh74=;
        b=WCDsLroj+/W9zjoCRgXZw0EmdcmBWivMgVqBTk20NoVD4BQMO0Hyo8Np9w0FP+KKkI
         pfLOE0r9rIJD0Pwk9m22bMSCPP3Dmud9ZVkp8DG89BhA/tgLpnrmOufIHuUxXKPLE5hF
         /NMznDW5wYtRl9Lx1qQpfiw8/VHcHBV0ZcTGIZ0DrY06U9pNZmiYbw3bzD5l3S7UIuDK
         elvIbLhc9bN58zBIxzsnA/lxbz6bjTEH1k6WgweR9Ndkev26GPK184hRAl8n/YTevk3J
         3zZPhZmXcouOKJAdGZSAHRA8dffQ2CwNUFNbGycJSq2YmtoaR3knOhv4Oc1czfTvu7Pa
         lEkA==
X-Forwarded-Encrypted: i=1; AL+hErHfmoi9lETlQFjcCMdBuhcaLJXbHqxc+uv/8YQG+6u6MsrxvFiEUCXvZg8iCWy/jn6Z5EDzSFiuPt/S7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkofjm804iCRQCiaCE6uBIBobmPyLJtWU2VcYt6dBANuQi5lA/
	oFjVRVTDswbLT04TnZhX4+5PPB16K9JBR1pM2QuF1OPDkM/e6DbRoQQP
X-Gm-Gg: AZFdTZfN0E9pMYmQae9sOFSIZV5p3zmvQC9WI2PIixA88RUXZEtw5OINYYMBr+hwGEq
	ktoNj9sYfaIPfQaOsP3M/heTGUcNl6iCW8bBmm2uW0OcdgvqLJbvOP8Mjq6HJUl+p1Yz764HaWB
	d+NEbIh1sS0MjM1j2rF6sB3PivI0uEgKjfAu+3DO65Vw4WonBc8Nyh1b0uc3YRiuXNCdT2Xy2xJ
	sJXsrJz/svL4SjDxV9O2sivqEiPlUfQvi/uPfN+6LAG+6iTXiUgoB3ejBmwF45wY+dczgHkfrxq
	JV3iej3Q+rB0ZqF3OO4mDY5gE3UnccrMEGLypbOOEPW85uZhq/hFWn4tN7CDykvjc50YG3QKVyW
	mrBKaYZedVAH18JvdZKEp11Lyd/E7EMVH8nW9NeQbcU5gmD/mCTMJf3Pes1Lo14uUfgYtKbz8LF
	1e12V5FGdih4qVmp+CgeCelithVTXlpwwooaXSt4IC218f32/sQFTNn1m5HghJajKjaVAteylKY
	GpAQq2Xw4eYTGGKoEgiQChCbxhy+g4MUDb5gJtQVuCJDSK6Co4EmX0TwGBRQiP1T5g0euSaIy8W
	GeT0NsbfOa2Evhxa8hOb+BBv3xj1eyO9a9YXVdEBkZGN4D1tLNDRNuD13mEyhX7InsZLokw1OqS
	28K4wMEfxWD++2rG+314oArC3K4QbFYJjsLUQmyMTP5NuyChL2Ff4oo5/T2StViZqNDDBafaIR8
	Nk7lZmWTQkApeQNtXAK2ClHwfeW4o=
X-Received: by 2002:a17:90a:e7c1:b0:3b4:fcba:8c50 with SMTP id 98e67ed59e1d1-3b94d10b250mr1063749a91.23.1797422407536;
        Wed, 16 Dec 2026 04:00:07 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm3549270a91.10.2026.12.16.04.00.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 04:00:07 -0800 (PST)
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
Subject: [PATCH v3 0/2] ASoC: rockchip: rockchip_sai: Runtime PM and IRQ probe cleanups
Date: Wed, 16 Dec 2026 18:59:48 +0700
Message-Id: <20261216115950.999-1-phucduc.bui@gmail.com>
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

This series cleans up runtime PM and IRQ handling in rockchip_sai and has
been tested on a Rockchip RK3576 ArmSoM Sige5 board:
 - Enable runtime PM earlier in probe and use a devm action for suspend 
   cleanup.
 - Propagate negative error codes other than -ENXIO from 
   platform_get_irq_optional().

Link v2: 
https://lore.kernel.org/all/20261215115945.207942-1-phucduc.bui@gmail.com/

Changes since v2:
 - Drop "Hold a runtime PM reference in IRQ handlers": the SAI IRQs are
   not shared on RK3576, the only SoC supported upstream,and the fsync 
   detection issues only affect SAI >=2311.  

Link v1: 
https://lore.kernel.org/all/20261214112640.532744-1-phucduc.bui@gmail.com/

Changes since v1:
 - Add a Fixes tag as suggested by Sashiko.
 - Restore the pm_runtime_use_autosuspend() call.
 - Disable FSYNC detection in the shutdown callback.
 - Remove my own Tested-by tag.

Best regards, 
Phuc

bui duc phuc (2):
  ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
  ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors

 sound/soc/rockchip/rockchip_sai.c | 111 +++++++++++++-----------------
 1 file changed, 48 insertions(+), 63 deletions(-)

-- 
2.43.0

