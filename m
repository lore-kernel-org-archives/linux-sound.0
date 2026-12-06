Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796521366;
	b=tHelGM/IeuawlbbtZvI3KPEam03uOgYmNdFSBRD2Rh3jALMqCfJAtEe+Mug6YjwTbP8E
	 NiTHMz7/AG0AXw3uenzli308j3rRDa9bl+VIPzj+0EYH1zbpCiRmvA0uNdwJWs783GJSI
	 xyq9pV9bpALxBjNHHUNmpD+ZCOJO1vbDxIIoZ+HtkcruzS3RImqtTX7ptYWpTiO/Sba68
	 0P5FMi3Fzvt6wh5NYHDogQ2oJyZiNZ0kAC+Xnxz753VJWwkcNqngGGo1XEVterIujNUXM
	 KclBWM/oiULVbOw0RVtVmSkbDn43n4Y2gGaqzV3n8gLE7vb21pTvXo1yIJw1zyHzCeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521366;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=dzGJYvgRN0TiV2Unm11itGYZe5VXL3FTv7R76l7qDNg=;
	b=FYnBZ5wXH2YndR8YjWm3eu4JA07kUDTuzfwYZfcKSF4d25b7XcLWywM+z9dllrE7iSRv
	 fEqCLz85yMiHQjbv8AvsqIzMBOmqnrNeKWYmlpqOMNuHKS1BjNhTUrpWKrqsnOcaQsJGE
	 zPTZGznC8R3thDAcILrB35SnIko9BFI10G7pStUCgumKLTCf+LNFV2uS27W6840w8/pLV
	 ZStZMGaexQcte6eLIFRVPyu8d9VOjFmhUgOaL+OI7zSDhAKlh9VNQ5AqJgmr2jBOV5rLy
	 VOfhXpQUSRw/ngy077PjvCTLZO1gD4GXw1LeioL8Xs1bfEcXxYyqien6A6Eivuo0dTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=emXZCDso;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48059606A68A;
	Sun,  6 Dec 2026 01:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48059606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=emXZCDso
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fdb37d48;
	Sun, 6 Dec 2026 09:42:35 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: lgirdwood@gmail.com
Cc: broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	ckeepax@opensource.cirrus.com,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: wm_adsp: Fix potential host buffer region leak
Date: Sun,  6 Dec 2026 09:42:34 +0800
Message-Id: <20261206014234.3413193-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2490468e203a2kunmd244303398ab6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGBhCVkJJHxlMT0IfT01LT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=emXZCDsofcW/NLqXvifQxIHNUD20n/qQZaWZYv/N0YGL4sqy0KquvORJh5QeyaUKv3eRMpzAsCTNaSYuYCYoAbpcCUFLrqFeCpzFD+cFu+t1yjigQa2/EBCfQPyXtuO7k2m713/dRXYjAuwsV6mpBMhrAWpssb25vXfTuCZE0ow=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=dzGJYvgRN0TiV2Unm11itGYZe5VXL3FTv7R76l7qDNg=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

wm_adsp_buffer_parse_coeff() populates the region array before checking
the buffer version. The unsupported-version path frees only the outer
buffer, which has not yet been added to the cleanup list.

Free the regions on that path. Population failures retain their existing
local cleanup.

This issue was found by our static analysis tool under development.

Fixes: 0f1d41a85bda ("ASoC: wm_adsp: Make compressed buffers optional")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 sound/soc/codecs/wm_adsp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/codecs/wm_adsp.c b/sound/soc/codecs/wm_adsp.c
index b8f3035..b149e4d 100644
--- a/sound/soc/codecs/wm_adsp.c
+++ b/sound/soc/codecs/wm_adsp.c
@@ -1618,6 +1618,7 @@ static int wm_adsp_buffer_parse_coeff(struct cs_dsp_coeff_ctl *cs_ctl)
 		adsp_err(dsp,
 			 "Host buffer coeff ver %u > supported version %u\n",
 			 version, HOST_BUF_COEFF_SUPPORTED_COMPAT_VER);
+		kfree(buf->regions);
 		ret = -EINVAL;
 		goto err;
 	}

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
-- 
2.53.0

