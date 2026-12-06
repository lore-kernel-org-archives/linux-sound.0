Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796553405;
	b=WWth/qFpvwydpQNV9p0/LwJelI40PYihW+c913+w9B7/WY+r4Qlv4vviTNyQG2SqmZON
	 pkcKQfBIsmeiMdnZl3lLcycUpyTO2p0UrncEi9oLpAXfB/mosgD6Y9eq7s0KIxNjrzjoU
	 oMRfjt5m++ZaTe6mhorJp9xxbCZ9ts17vX2G2phLbdfCV5ZfAZ7FvySO9I5VZl+joExyU
	 0sDXGSkc+OIp1f3Izoz6Z2t2Ga1PmryL1XWcL4ieVZ8tuaO20xv+Zb4LhQgmCdwSccA9s
	 2oZ3QL9iXTx9lwGYSYk4jOnNDH3FYeOUqHviQ5vRZnsBG7iUM2lWV60s3FpL9DkyIXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ru0gYYc8ZTKtQ04a9/GiKfhzo1l4Q3pmXxziNw9X0U=;
	b=f4HlCvRPVyi0FyX8JITVKf+W1F7DjfTYyAxGtNFrvtFkQjbMKYqKeoT5DHcNcuns5iVC
	 WN/0iFVjKXQNzzkQdg2iJdgSLV4h2E5AdHcXohH3seMhM6+Uk6pAkzaD7fCrlhuF0dXdh
	 ls/UXBOZcWjn9YqBDLhJFQcE/pO505bd/pS/WLSSAC5uktN4vY2uVoNogTDqk7nU94kW/
	 hElwlNCQTPSI7cf6/ljadWxiTWWxQl95Z7UEdS11xG7vmDTOttbI8k1NRLJzK7rozV+0w
	 2xfYx58UptHXb4d1M4TLPUJvqGdAsJaXwTxxVygfx3MzkFI6bUPnuve33AiF4ESbd/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jz+u9uR0;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3293606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 10:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3293606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jz+u9uR0
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387504e1934so2520983eec.1
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 02:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796553404; x=1797158204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ru0gYYc8ZTKtQ04a9/GiKfhzo1l4Q3pmXxziNw9X0U=;
        b=jz+u9uR0voIXN70GA6OXprJO+LVbJlaMax9r6ebcmI3IxtUlHE5223z+8AmGHAwTfL
         DQ+8U5i42EWkq0u/qccMvGphLC0DRDPgj9jDvzr7iSvOoWLWHhN7SuKeSgkJvlTQBgjj
         wUp6km3pfRtJhwEKJi8HuAP4vYfBuiIrf5bYvbZUkUT7MSvu+Pxt6V9ESnF529eOHlk/
         4IXKqG2zClEMD3R6YAVDf0skKnzeMdTAVIYSRGrftqRhlWq5+vQwtQsG5mgcWZqjspLm
         VIGz98iz8FbeVmMFACU1Vg9TilLqlON7Z+3eFbdGQy7Z8MD5wt5oSI0izdQ3ZD7cFbmT
         IqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796553404; x=1797158204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ru0gYYc8ZTKtQ04a9/GiKfhzo1l4Q3pmXxziNw9X0U=;
        b=0JrKRghjPeGYS0gJIC1Qr6+3yXzmlnJfKj0gBwwMxQ32DLynWP3TdZATRkCQ0vbItL
         AjWRJ8gm7dQROqZersivTmHCvLmlIcagFS3H40Zrm6JitvxGwyWCnDovgauj8ajIVEvQ
         RmY6fJZOCeCGdFTsc10JihiGegd3GL+vFxZjtMI+FLYzMLghRge27r2lzT0i6wlfHjsh
         NU2SCu89ZoOGR360/5nLn+23dOMDF53NCh6VmLZ3A15B8iucuDbPzpQzZG/050l13dsD
         mFjrTD9VR3XGFxgblJzDxAc3jMrOoQyo211tbaXbkSpIYdjnQbzGi3P4vANkEMGrURPp
         JtaA==
X-Forwarded-Encrypted: i=1; AL+hErFPolkrpZ1gRRiitb0zAJjVjEObkPaZ2ik1yBXOaciWBFzm1lQM+PVUAGnqOYYzv1wxoSp1kuDYEV9vFA==@vger.kernel.org
X-Gm-Message-State: AB4q+uELJSa3y9ySYtH/mFdU0nlJj9UNef/pVKloCtES9a4rK8hUb4Hg
	/LNchd3F0xnbNIADIXFsp4axZS2xP2W18wlrEPTJQhVmN4ChKQkvT8UF
X-Gm-Gg: AZFdTZeaROx5g052PIpyPRxGy+E+5+plf9JjMAPkI3ejUDqpggrLclN8Y1ZO/V/ISfD
	da3FD+KXEyoZKCxiDxCijM3MuZp3lBifoDYKU9UWql5QdptyH+VUdr3D35Nz42Jdyp8p8Dq8lDS
	yXQbduNLMtqSpFf7gaCYSBdAuHh68eaA4m5cx1mbBMKjGKoV/VF8MdCCbscTxM3in1CNTVytiqZ
	15kpf/BC51oLKjin9ZENcsDvZ14itT3SN6/UierVF8Ix51FeIGzdhbwKjh0pBiokcperZDPz19Y
	5EWu32gTxNZXXKjupxaPVynwb1OD7Y7ovmHDkCpS8QwfBqpzrgVqetR565DdsA/Dhm/ICxukqG6
	igGjpiHsqh64/7nUjjXk0AJio5tVH8U3E2qU5aWrXwlNZZOlYyOZVGqA8uF2QUEKUkE8Q7aiOAp
	rAhwSliwqaM9ptZnrnQAHz34jcdCTJMUaxw4wLn4qsgBLotf+aVUFrE6bNy2zfYurTBHCcGTj/z
	e+IjXXysXqFulzEl2vkqFR3uyqhtg9sQQe/ENjVF1QxOxArqi5ZbDiptjhft+QyqT/1TPAyvx8a
	cabw+S3RoI1RPyFDob/yHTsDL0RNYYGqIdvSAtoR0awLQd6qpw==
X-Received: by 2002:a05:7300:d0a1:b0:387:490c:a366 with SMTP id 5a478bee46e88-387521e4fedmr7668303eec.41.1796553403911;
        Sun, 06 Dec 2026 02:36:43 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.80])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm32498862eec.11.2026.12.06.02.36.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:36:43 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda: Use readl() to read PPCTL register
Date: Sun,  6 Dec 2026 10:35:49 +0000
Message-ID: <20261206103549.3322-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206101500.2818-1-sreekuttan2156239@gmail.com>
References: <20261206101500.2818-1-sreekuttan2156239@gmail.com>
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

The PPCTL register is a 32-bit register, but
snd_hdac_ext_stream_decouple_locked() currently uses readw()
to read it.

This reads only the lower 16 bits of the register. As a
result, PROCEN bits above bit 15 cannot be detected, causing
the function to incorrectly determine the stream decoupling
state on hardware that implements these bits.

Use readl() instead of readw() to read the full 32-bit
PPCTL register. This allows the function to correctly check
all implemented PROCEN bits across supported hardware
generations.

Fixes: 09a8bf812c66 ("ALSA: hda: check stream decoupled register state")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v2:
 - Add Fixes trailer.

 sound/hda/core/ext/stream.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/core/ext/stream.c b/sound/hda/core/ext/stream.c
index 1f96e0484660..23fe9291c04d 100644
--- a/sound/hda/core/ext/stream.c
+++ b/sound/hda/core/ext/stream.c
@@ -143,7 +143,7 @@ void snd_hdac_ext_stream_decouple_locked(struct hdac_bus *bus,
 	u32 val;
 	int mask = AZX_PPCTL_PROCEN(hstream->index);
 
-	val = readw(bus->ppcap + AZX_REG_PP_PPCTL) & mask;
+	val = readl(bus->ppcap + AZX_REG_PP_PPCTL) & mask;
 
 	if (decouple && !val)
 		snd_hdac_updatel(bus->ppcap, AZX_REG_PP_PPCTL, mask, mask);
-- 
2.55.0

