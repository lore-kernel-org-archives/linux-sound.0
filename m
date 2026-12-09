Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835931;
	b=X5v88XhrMX/c0tSU+lMg425eMlZG6KYN3kzGtG3caADsWGcdICFaxpuJKB2Y/CJCYFI7
	 Cx4I+MIcjB/A3kG8JjXG1W16Rwi+mkFyid+jYVT74pUE+WpkTzOTIOmpkjro6A+2Uy2Bg
	 HXpEDoReGpTRJ40brGOwH7SeaKpZh/5cZbnlcbRBJkf4BZchLaE4RUOnrM2BCu++UklPE
	 fNN2hTSlVAewvipy1/zfYA3Hwr5y6gY39rz1kGKKqtv+P49yY2a/4N/XHLEZbLQ4ruB35
	 IKOz/MjoIYLpio/iB4AD41cN1DiyWM704Q5I6vnUbhYFyF6YvtVoS/DnJF5bWYQx26w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=DsMcFbk9cp+1R69JHH8dbRmd0okeug1fu9gQH77jccs=;
	b=YjnFSyCl37HmEPIJVvBrvcoYuwXGVXftSKUzPZkNtgCgxT0EAT+RNGUsRSAS3b07dPgR
	 HJ+mAHok1bV4yEUSphpjwZRk5jb24yDYLXtQURL0fMBNklaw3uXAat+t5Kgv5/WIDhNOH
	 Y4OEQ5fUpwL5r8dN9ruhyi64QtKn/aooi7dlduUg8RugjAKSRXIUUecjwcrKqANgNf5O1
	 IJWEDiufxi7zlm1dpIEvGQIpaRH8mUwjynDlZIIeLKy8puOJMVpRChxx8TQh1wj/Jj5PG
	 gdeMvc0pdk6WtHDejV5UenkeCHZ+WtxRQhOM3umlPnDk6NkSo7MgavZaMihr2tCibgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZVjE8Q0;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912FA606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 17:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 912FA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZVjE8Q0
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so10274655e9.2
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 09:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835929; x=1797440729; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DsMcFbk9cp+1R69JHH8dbRmd0okeug1fu9gQH77jccs=;
        b=CZVjE8Q0CSD0kbVoFPoC/RH5UoRzYnyhcXmvaSRUSQJ50Lm3wXgfyzlIxdhbjQVskZ
         qdAb/a2lFnCoHqSniCXvPTjo5q2DXeXWM4gF38Oz7vknPegsKnQOu+mRtBAw3x3KYGei
         0PB+xE2E1ZJ+vV2+vWbwItEo78P1qZ1is71w2u69XL4yL7chOzzgEbaXzUCbFSC6sehd
         /py/i21PWNbcSn325PoYJyVhHFNCCVORDCUVoE1zWJ44/qb/kxJvssO8jJTQ/CUIJgyt
         5gBR0ScCt5sTPbzrZUV9++tfc93PkSYPskRwl+l2HMF8tRV5Nml8egefqZH7RYxTMSSo
         cIHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835929; x=1797440729;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DsMcFbk9cp+1R69JHH8dbRmd0okeug1fu9gQH77jccs=;
        b=djcQmhK8Nz33ySTmrTv1BenM9KRMHC7z7HKWRaFKZOnBBwAfC2nRAO4zh0WFm+/Jgy
         YyFook75x1Ql9HESA6eUhSZvdnZ50Vlul69Hydy99Yl57JNf21N017VFVGxDP1KPqBAV
         Q0G4zfeULWFPxBD76SPYcB9rMS/Xw7U7Nr7DJDKLBa/BppBGXHCIPlsgJZyIm7vP56iG
         jtXldW6bRkGfPojMje5bSPrBn7PK/d2xrNPq8qFYJnBpwXMcr4uCNT9wErSrRXv0vldz
         rAkHjy/p8aZihZF6yId/pf/xyqZRmQnqwRrSKqe7Ibv8j+rKdJlDO8blVP6Q8y9Tebif
         at7g==
X-Gm-Message-State: APuU4Z/+ljhNMsmnJAuSx3bGnEdu2Q0/NR3cKFTAWuVCGrnAUxIoRpGD
	0+fyWPemveK638zAjTjB14EFe/1Gu/ipkjAWNvdVBsXl/F2rXpfC3KRS
X-Gm-Gg: AZFdTZccHZsaNLI9WtbaoJzpWfNjYrjKKyyd32IZNMVbbyvXmTX8el0ucX/9Aq9obNG
	B5/yf9EnEKqx1LimZQzfH6hxidquH/GTd1JV9qugYXlB38YjbMwjx1e3x3GKkYazHn0OgjqevJT
	eWxnQRs6tqVCgCFOSg+kKQpMUNYwXVEIDFV5AYV5ZRZ+an7yaavSV1iMHrOFpvh5nWAu7TL9m3x
	8Li03W2GDTMrMkeR1avox62+Npe6P9yaXcODHSzo1kqv6iN/MvGZTyxW9DqjWm+k+OO7uxQFB/9
	QCQYPaHAmiHfHJt/IphkZlNZ9SXxdApWSoy4HeHxYfGwqzczdK0B3ZdPkOv8peSeZsU9HOw5nkN
	8Z5TTGk7fp+EIZpyE81CzDa9OBYE8JbYq59BztM1FgAtDmctfoDKmn/fCtf/IulTYVqNwRevCQ4
	HQUTMv66+ddEz6V0/vSbUAcNW+8equhQZz577SyxBq2HQwTLl1OrryfkgDOAyLvtJKedRReH8Lw
	E7NtghBEZhpF6Rob3Qd+y6KsympKTLqEaZohWI3XHd50IALe6zwGisYmhhlbWk3vc4GdreABnjN
	ekQUeYzLU0EROBVLJuK+j7exZ8OvxFS3vghwKk3s3mnB2RQF/c3fOv801A5+Jbzf9s9ExQb///X
	VGZEoMjZs1+a/8cAZPScflVEqV4HdNXQWZjVFLXFfLOpjOPdl1A4TLZd2ueufdw8UmSodtYcZCq
	gMyHo2tQ==
X-Received: by 2002:a05:600c:1384:b0:4b1:2026:6b41 with SMTP id 5b1f17b1804b1-4bc0ed3a289mr69780405e9.30.1796835928839;
        Wed, 09 Dec 2026 09:05:28 -0800 (PST)
Received: from [127.0.1.1] ([2001:4bb8:139:e73d:a170:4d18:e357:1e45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19604d2e6sm866513f8f.23.2026.12.09.09.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:05:28 -0800 (PST)
From: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Subject: [PATCH 0/2] Update email address in MAINTAINERS and one DT binding
Date: Wed, 09 Dec 2026 18:05:24 +0100
Message-Id: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3dKClMSS1PjU3MTMHN1kE1MDS4tUAzPzpFQloJaCotS0zAqwcdG
 xtbUAd+StnV4AAAA=
X-Change-ID: 20261209-update_email-c45098e067be
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Javier Carrasco <javier.carrasco.cruz@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=705;
 i=javier.carrasco.cruz@gmail.com; s=default; h=from:subject:message-id;
 bh=d86q6Afqinw++cI3bhXkMOJuLMFRv8kb7/sLkP6EFiM=;
 b=owGbwMvMwCVm0N/85L2KVTvjabUkhmzJrrClwgEP5++NX9dYaiBmvdT3+O/SLLlruxbXVgfn9
 NrOUNjZUcrCIMbFICumyFJ/V+pB5LFzT7/5HF0IM4eVCWQIAxenAEykazXD/6IkFtvH4ltkWbIE
 urQZvL9u3ZDLHeQXdVbkZ0ixqv1HTob/tc+s9iyu+Hxj8epK1VnGUxcFbdMQ3rJsuuydr53eca9
 uswIA
X-Developer-Key: i=javier.carrasco.cruz@gmail.com; a=openpgp;
 fpr=7FDD1AE059C6CEE5F64CC5A1308F83E4EF243A87

The listed address does not exist anymore, but I still maintain
touch-overlay and the affected DT binding.

Signed-off-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
---
Javier Carrasco (2):
      ASoC: dt-bindings: xmos,xvf3500: update maintainer's email address
      MAINTAINERS: update my email address for touch-overlay

 Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml | 2 +-
 MAINTAINERS                                               | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261209-update_email-c45098e067be

Best regards,
-- 
Javier Carrasco <javier.carrasco.cruz@gmail.com>

