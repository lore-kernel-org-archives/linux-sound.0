Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466270;
	b=r6JmuXAs6/WbiUESY9SJMx9QWad2+ie/uVYf97QuqjUj+vlB81bm8zLsgp75M9Cs2AwW
	 Z8KUuuKlz2u7yQrJ1omdtJ2IjZ8E23vW5DF8iPtoq53XhBtQba7j5LD4JHJVCXwknyjod
	 V890uIpuWot6MWyQnzAKJFME9XYjzR7hWLoxjw4usHl+LWzeWW5klLaJt0xQt7Z7e7TtB
	 0ie5V3NMnd4OpNJmwgxfUGCvwIQmwYfMbsGUwJXXlz3t91BhZ8SvNvxsK0fOuZe1uSRid
	 LNyBQt8SAxRPELnUNT1vmmLjKACuBTljo8SplQw3URcDy+LfCPVZTGLxHq4zq7Gs1/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7P+TQ8ekwd44qpCOqkz8Qg1vHSw3HHmZWCp+7m6Qzpo=;
	b=xEJtOPU8Uiv9c92WA24zus92cJFQPsZOX9KfBawQjxC3ZHuRGEFVvhNQK5ttjz8YXoEH
	 9etOnPqbJ6nNbLQxp/6/0Ug/J4w7/od9dsFXW3b+Pkx3mJoqvTXZ35HlboXzY5hMZbi3B
	 fJf9jQQZMcU77WZ/yIRIchAgrxS7lxbuiW98ww1suwAiOHPf9I+kmt+IHfpjW+Ldun8lN
	 K4hrNGiUBqXUFocHxpRp5jnNHGhPUPK1DPFf1TpYg4Q5P/ZPdJulum2dSkYG8B1W1AD+a
	 KHa5DdZwgBoJPWBa8vMn0EtOmrV7WMSr9Ce4c/j2pkzp8O4VdwejbE+hJgM4QHc1kkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGWy27jL;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215A6606A698
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 00:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215A6606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGWy27jL
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f06ff94acfso1169735ad.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 16:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466265; x=1798071065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7P+TQ8ekwd44qpCOqkz8Qg1vHSw3HHmZWCp+7m6Qzpo=;
        b=qGWy27jLqOmaYCabBF2MQUC8x8wN4j58bSdV3jzLe5j4sMV1U89y2JGntaYtqSUitU
         B+Rucw017835zLOkhkVjSBMZ4B4TZt7kJNlEwoXvJHb5MH69kW+5xWxxHYU07fJjGwIt
         PIytaJlqulFRmG05aQ18+AHjnCyLgHX+AOLanh5tB1esuTQkJmUpkjDi+pzuyJwFMBLt
         kQsdezNwOdP0f25OhQIhe3n7XLrmgNUkSXbKDFldGsPf6mqWJFW+hRXz7WCKRAdydqW6
         B9hrSVxmCETZDl0a9zTAXnOf3Ar3zFSnZPEVNW62P+gbN8+Fo1WjkfcsneQwCdNMbJlT
         nH0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466265; x=1798071065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7P+TQ8ekwd44qpCOqkz8Qg1vHSw3HHmZWCp+7m6Qzpo=;
        b=OAAb6W9WVnF6u4lRWYyGf92NGM3XNPOS4UQdlAUKGAD4/XfheRwvmxsg8O1C27ojuA
         dqrN3c5eLRPn1GPXL7IfA1OF4kez8f3pzO3ijhgKUuQNKw7YGbFflBLxClWoA4vC/0I2
         qtyeYo2nSltx0R0n/z6YnkB1EYd8kRltv1vK4iKTNbz1jGPfVKASyb39Ls526STXW3j0
         qQVTkSjHehTGy7RbxK5JM3VZCpzFr0PAA/h9axm49EtFb40WVu2nCMRXUHzmkVnjmTt/
         ADRBg0CbCRbVzIPJrkarOm2m+CpCD+DFdEYerObMKhrwYsmAdbk5yWyF1hr9rTCNX22A
         UTtQ==
X-Forwarded-Encrypted: i=1; AL+hErE2wSsRPbWZC+efPgnHxcpNCfkp10fD7/rdy8nKmfw8rCVkB8wxr6GFNzZUz+fK4kSj2i9knewql8qKcA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7TCDoIRYO9jBAk6z3ToZm08I6Ex80vx0QgXkJyjZEz+6HsG5J
	9XSOIy8FccRENNNluFxhnfziOKciWlgCqWjYlDQIPAoE159LS6AvHY7B
X-Gm-Gg: AZFdTZehd9vfDNsDKxNlrhD5CQtJ4A77kn5bDIskwUb3NBltcNAN903FcaciTiRuyI+
	bj3isYtcu7vJxFrOFd3RtfTtKRcnofbKUDAliZIK0TwGWdXWWJFzvGZJcEOEAISKJHR1rBxd2fa
	TChKk/HsQv9mJU+8cb0KA03vVt3/ucJI75bchG3b9sh9cOCCpNaiXLIRbJ+70B6PXXDzdW1YY2Z
	sIg52iOMmO6dLbVmFkFYUwaJpxP+CQ5+ps8trnpcQM6ySR3fPadPOMIw+5SCDqY/7R9nFbnd4h6
	mIWgsDhpJXHUnH1ADhSV1LlhNVE84GTqDIk/bQn7rL+HStdnTDTtZEqAVj6KcQbgzOxk8vbQGre
	Q1Fuv+0Nv+VZlQICuqesqGirKvdwIRA74eYxBFSpGzXNjBzQXKGjf9UM0ZHhs3PkUKyExVnZ0xN
	tgLKuWWeIR0T/LngvklzRdNZXLzVs+EpY08D0Eq/TPR+fyZuI7U9HmXkBFsfJFKe/9Z3oecgM5D
	LGHuasXRODrhk8ZyCtkxKIEOvB0kTXw9FW8863Q/FGbeUY6ZqxLdBzhax+ga7I2x87nvm+Tfu4r
	2E4PXry/VIut8um2tAF5D/CiyoZq1k5A9hrHe0ekXhnIPQJpLb+UsIXmyfmTdEbX6cGRYlHeUtp
	RCsoVdtfLOvuaM1IKl4EuBHJBEwZJYwlszHauG/Xcm14VvVFNmZbF4zeahf0oZOv5PdZE17al40
	jcx4wwPK9oNSQhmL2A5WV2Nett3mw=
X-Received: by 2002:a17:902:d549:b0:2e3:1bb4:6121 with SMTP id d9443c01a7336-2f548ca4fadmr1039685ad.49.1797466265373;
        Wed, 16 Dec 2026 16:11:05 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54078ff43sm4516735ad.18.2026.12.16.16.11.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 16:11:04 -0800 (PST)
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
Subject: [PATCH v5 0/4] ASoC: fsl_micfil: Fix runtime PM and resource handling
Date: Thu, 17 Dec 2026 07:10:45 +0700
Message-Id: <20261217001049.1309-1-phucduc.bui@gmail.com>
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

Fix several runtime PM and clock handling issues in the
MICFIL driver, simplify probe error handling.

Link v4:
https://lore.kernel.org/all/20261211114602.787526-1-phucduc.bui@gmail.com/
Changes since v4:
 - Drop "ASoC: fsl_micfil: Hold a runtime PM reference in IRQ handlers":
   the MICFIL interrupts do not appear to be shared with other devices on 
   any supported SoC (i.MX8MM/8MN/8MP/91/93/943/94/95/952), according to
   the SoC device trees and, for i.MX8MP, the Reference Manual (Table 7-1).

Link v3:
https://lore.kernel.org/all/20261209133851.1244-1-phucduc.bui@gmail.com/
Changes since v3:
 - Merge patch 3 into patch 5.
 - Move IRQ registration after enabling runtime PM.
 - Fix the condition used to check the return value of 
   pm_runtime_get_if_active().

Link v2:
https://lore.kernel.org/all/20261208111208.58926-1-phucduc.bui@gmail.com/
Changes since v2:
 - Hold a runtime PM reference in the IRQ handlers instead of checking
   regmap_read() return values, as suggested by Mark Brown.
 - Updated the Fixes tags based on Sashiko's review.

Link v1: 
https://lore.kernel.org/all/20261207114143.491580-1-phucduc.bui@gmail.com/
Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.
 - Checked all volatile register reads in interrupt handlers.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (4):
  ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime
    PM
  ASoC: fsl_micfil: Fix clock leak on probe error path
  ASoC: fsl_micfil: Simplify probe error handling
  ASoC: fsl_micfil: Use devm_pm_runtime_enable()

 sound/soc/fsl/fsl_micfil.c | 129 +++++++++++++++++--------------------
 1 file changed, 58 insertions(+), 71 deletions(-)

-- 
2.43.0

