Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498828;
	b=yzZgpZ2HpYIIpe+W/A6XiK9ta2iAItvKijIvMvd+ojKyx4uNOrALMdPc0E17y9msvZ9i
	 iyhbnorq2gSjFz1sD7JNDbQLrQlCksGxhfc3504LTqLubXPLXaC/s2fLmZpvcnd8Bzn8y
	 PbWig4PpFW99PRCNl7T5zbSdam4iXtLasm0hSB6jYAsJso3ochMcsTuVV7P8Owz7CDdXb
	 zyMRgFhRngPEKLl0i6/Vef1M8hMhDm8ez2yGPkarShmhvfRshYDvnd+vbxq88MuPFfalU
	 vAAf0JrIriz2byZVOxtmnLC8NwhcW115znuYGLa46Me88SWiruT7F6wVvNm1QaafR0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DweyZ1SBUfJXzEWHRptDQC/B6V9NTGJGjq9xrv1l7jE=;
	b=C4zB2hKQi206mGL+VPrIdO6dmoi+9hMgFg4/aY9eLbZgqVl/KXQzUk2Epylm5GLB29y7
	 XEQ66D9+OQr//3nvq0GTEvyXc35xGZ08cK+oJrDJzEkpvAkpV+cCLtrbHqzbRT7Z3A2qu
	 x+O4IYB/AT5xs8VhPbOKun+MnXLi74CdWWFZFsT93WDc7+SP056QhUisecrvpkod/pl3W
	 gHBca4ta/46L/W3e0cmgvyd78J60NawDkfQKfGdtSB9fUAe+kEZUGNYkIsHOm0z4+uuuz
	 e1EqOzhdkTQEQyECv074d+Om6C4Ib/WCtYD9pD5x98W5mJPZvG2PEDOl3yh0s3smC3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgFblelr;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A06C606A684
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 23:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A06C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgFblelr
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5c38122fbso3117791e87.0
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 15:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498826; x=1799103626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DweyZ1SBUfJXzEWHRptDQC/B6V9NTGJGjq9xrv1l7jE=;
        b=QgFblelrQyEHCJcrmbZM+gDgzgkHD5z9HlpaqvzC4gMazPYQ6CZZmx5A8cD7brrKpn
         Azd6OwXT86PFhF1TSlEOHhmY0U9fKEujYZ7bLmsIh3BFINu4krX8UFf3WDhnNlVgX/iK
         5YEC0+R8I0QGjPAq9j0ZiWBKI5i0rUJbfWyKAp0SZeB7Issk4inxskEk07tXyd1KvxkE
         X8WqYqKmB84NH93A5MGf9rPyXoTzzXxUyrq5bR/JJrM5f7TQswVIkSubyF+Zm563hXiw
         LhY0Cst42gkcIWXJKDvpkPhXEPzClk4Umk6bQaIcx/DiO1sLk6+ZO96eY3QTRHkXuDCB
         EbYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498826; x=1799103626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DweyZ1SBUfJXzEWHRptDQC/B6V9NTGJGjq9xrv1l7jE=;
        b=seYjWZBXkYnDEKTQzJLw5sBF+1HOuODiesQc1aGX+o6NV9IVbf6TkcsOH5HKxlM5gC
         /DUSc3C+JhYXoYrJeDjxmncSmOZrg/jnbAWyoDdEC4KEZ5a9WzMKPu+biDmxdRO2R+/T
         z4zIH6R8+5lL9OqplV/m2Yz2eyehphsrkVK57TIvTbfFMhDi5w4bYHhS0t3SSv2anH4z
         27dofeKQqeSv/VI5b/++ERHGd4Bjo1v8SN1LAl7ukhgoNihvRGm/vMk33TYR+7AUTvaX
         CrMAo7uSg5ki3kojKUrQg46on+UhytVq9w0yLD9tE+TlsuvIaMYYRUy1jHiXA9kwTb6A
         snPg==
X-Forwarded-Encrypted: i=1; AL+hErFEqyqO1GrZK5M7QSNhFLyRLLJQW7bepsbxw54xkBVjr5TXpEsUhbc+ZXv8x5xSJUL5C3WVklRF3uOVKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNPcamOcskz0qff115SoBHjNMXYm6CIEaD7/Cuku4J9ea1Bs3t
	oLrmSSKTiURq+okQ869H6V5+FbTBnBGKukh0gR2HVMjRfCnEAYXv0SDm
X-Gm-Gg: AZFdTZeMs2rqJ5CBiwlrvobWE8r3ALlwrNNuOryWh704U9lLy1AVNIczsIctZzJMauh
	o6lbSpDUOKPDYJ85RHJiJ8h/n1c8PqVA5Kex3TdMNnw3ekKT0pucVUA3Y+hY5zccie2qP2vkn5x
	OLWLwMUfxWBk8BBEcJ5l1j0tI7zUUFNe/2yNvHAI1ybWA0nrsnJmdX14HJ+d8ZLgQfY9t022Z9l
	RYlPvx/SpTmwS83w1fbwUsgiVatHESm6y/q7Uh+VUZ2nE4NlYFm/yJJnqULpC4Vu5A5NSujDzwq
	/BksDrz5WMFluoqHOPHLQr5ezlL2y1zXqfEXIMzD9I431AO7I7kAO6Cj3rmE2Rt8MmXpCEjjSS+
	fZ3pbks7XMTRPAKqGaJVcVlA/lLpND3D0THW6L68XEl+bZerOHQ3l6pjCgjkSsCt/XqFKIcNpBv
	ZCWtDdM8FpNdSFWQVsTSl0GsRd513dFGjKXVAd3Q/UIP/3q1Un5GUBtRTZxadE+UYFWCWeCblJr
	JSeXVZiwUj8wPRvja2VQ0aFPVojz2cXfMNqp9T4jq8O5w3cQsgq8ObcszvBJcFNQwknEmaWKd1A
	EfChDouj/dYwtpw0aNYPCQDNHtVwyWsWKLlOGXuOzsmnK3pcLDo4xZLiBII87rB9Y7XYbKlf6ou
	Xp7kXcFK/+jFdkZjHVq2t0aT1eFMqV8TTF2wgyr8D42NlNg46SiEheeJiYUtbLY1Lg/CFOpkbJp
	kfvYZM3WpUyy+kWPMi
X-Received: by 2002:a05:6512:3b08:b0:5c5:76b7:da0c with SMTP id 2adb3069b0e04-5c5a3d2c499mr4316127e87.47.1798498826228;
        Mon, 28 Dec 2026 15:00:26 -0800 (PST)
Received: from nitro-v15.taild78ab1.ts.net (28-74-201-46.pool.ukrtel.net. [46.201.74.28])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a040sm5551209e87.68.2026.12.28.15.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:00:25 -0800 (PST)
From: Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
To: tiwai@suse.com
Cc: perex@perex.cz,
	kailang@realtek.com,
	nguyenthanhnhat397@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
Subject: [PATCH 0/2] ALSA: hda/realtek: Fix headset mic detection on ALC245
Date: Tue, 29 Dec 2026 00:59:26 +0200
Message-ID: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Since commit 097bfe692361 ("ALSA: hda/realtek: Restore headset mic COEF
and restart HP JD on init"), also backported to 7.3.9, the headset mic on
Acer Nitro ANV15-41 disconnects for about 700ms each time the codec wakes
up from runtime suspend. This is a regression, fixed by patch 2.

Patch 1 fixes the headset mic staying undetected when the headset is
already plugged in at boot. This was broken before that commit too, and
the commit fixed it only partially.

Both patches were tested together on Acer Nitro ANV15-41 only, with a
headset. Headphones without a mic at boot were not tested. The fixup is
shared with other machines, so testing on those would be appreciated,
especially on Predator PHN16-71.

Oleg Kucheryavenko (2):
  ALSA: hda/realtek: Wait for headset mic detection at probe
  ALSA: hda/realtek: Don't restart HP JD at each runtime resume

 sound/hda/codecs/realtek/alc269.c | 34 ++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

