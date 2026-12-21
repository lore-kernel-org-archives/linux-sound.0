Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816230;
	b=0nEdu1UeEKnGrZ5qTfV1/48EnBfBZ01S9//JktTAnLidV4Pn5dDsjTGwm0hrR7Qxz0Ey
	 RgoejaRJ3yBG6NFNPCFC4KZC0Srl4LVyIIKmdZrxMehKwcRV/lBarZ5Bh/TqeWHLeQ69N
	 KpVaVsnvISuVUpDM0tpKsXYMiKR278i01MBLfxIYnfJSBpz1bbvBa3GWgKytBrgcJy3Ab
	 McSpT0cHrFiuO6zLF7qKNSWhC9g3w0UnnoMGdInP4geR9eEHD539dMiNoAHuEk/B3+HNd
	 nK4t9YA+pf4PLgA99X8BpXC1kxVuoUZi6BP3GsQKGsXbOR8rohKqri3veFCnACGtNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TBBdKvDa2uDmyRAxAXe5Hgjgl02642wGvVK2rfBRX/8=;
	b=4P29jrhcCk60TYOZSi7zKtZjS7LmBW9qbpwrgG+e3fa4icI6bAWKgTv8MYtEISJpj5er
	 NpUbv13Ons3AQ2XW1PZ/lcujrcO2+VEIFsZETcZZ5grAxCUDv9zSnfalgkRCKzlv3WNCC
	 A/BsEGUN/XRAr89VREsZCVezcWxHkZLK8VYbsDMLPI8OJeJu0NNCTUFIkybIehPUHoelg
	 QrQggRiAkU+VFKv63DPZLB5UVpgByGkAdmTCTgxmYtRNXVTX91xDe5HeG+B1vZYfen0rn
	 kRDikT/LPL3byt1kVvaqMU+6MfN/ferGvKkh8eFSf3Ahy0SvwnVorFsOZ0CHHfGroiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUYHxmg7;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C417606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C417606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUYHxmg7
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-952968a0784so108180185a.1
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 17:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816229; x=1798421029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TBBdKvDa2uDmyRAxAXe5Hgjgl02642wGvVK2rfBRX/8=;
        b=eUYHxmg7UbctxGMkxVeuYQmV1LYpl0sFueTFyKoPCZWvX4tXIAW+VoYnFoAheSRR39
         9SkrkeyahIYcZDGQ6cfPXG+7SNoM8liaJEMqEt8POol2qTmnCWlg6S/X0Na7MrWgugdG
         yNv7iBXrifcBD+X3IbeAO81xmoVHAQliYA6rsUgxixD12mhIE/OLLVKaxPUOlQOo1BVz
         h1E1ag8cL9Kh17ybvoDoiSqagH3E8IZ+QJPvBIQA32dIePg+XWHYse14LuxAvsAylr7y
         ydLQd7bYy6N/1iWV0H5tST9alhtZ0eB6p3wYrNMCbLHxIeBVcE78NTCjqL8NG0kIoe4e
         pk/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816229; x=1798421029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBBdKvDa2uDmyRAxAXe5Hgjgl02642wGvVK2rfBRX/8=;
        b=bWRbh8kVsGeRKMFqzdTdx9pB81I9L2wInXz+qTJ2g28p+1TC+9S9ej9e9FELdIhW/b
         aO7N52GQ4oBk0j9DPqHNCMSxkYrHdBvuD8Gh94HGADCdF6aq4v5hM6E5BAnr04ezUuD7
         dqkWiVm832CzR9iTNp9N914fX3peS7Mp7n8GXZ+eHQyqBkAHypGAud7cdboB6q23OQmN
         64sJbmvNw95kzMARohKqeHs8hr85uHZsYUfPN/on4CNuoJjwVyuHJWoCkWgI74QyqYzK
         SxExImGHDcX5N8zaK740YsGxdB1OW1KvVhgRGW3AwuhsOf/4aJXiKDBjUeNtOW06GTk2
         9fMg==
X-Forwarded-Encrypted: i=1; AL+hErGqPuTjSdTkOeSHYpJ+7ElhkK8tynglh410PX3w8rWsSPsXQ6ei/FxkTecYQT5JykXXR9QrwZUXYTyhiQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTS2wgkxzgQqxOzfrvnrb8tPtJdFY7V0OVfqAdgye7xoYa3Byb
	1JcTcj9JluoA9a3NJ+rHReJABSQoR//KwL5L7FEvKVi2cK9ZNDzu9OrS
X-Gm-Gg: AZFdTZfA3+Tp0WTqd1pW/5JhosuUvvfCjGUTDg9abQ4sbdnhCFG15Cuc3ugYs17AL1E
	FhXsmW1akjTA4JqUL/vGwD5lefrrObTZcCuMHO3yGsKSOxqUPUa+/v5EzNvb3SCUFxHNzaedcNh
	K09mW/KkNZ55vktoflqL8VeCIMFNj1FMTKRTSdtq0OSXgtbLBiOTPW4mo7sS3d0lx8jgZwCPuaU
	T3xnVU1I7TeP4tC/T6eAglgO+n+5bE1/pX0lk1xB3sk27CAjoRA1CPr5okQLRKi3UICceYkvsfU
	NA2syZXs3Ii58nudaH1+SSR4cgurPZ+Q97I78fNg0pX9Z5L4dGQmgIY0lMmxyosjsht1HkGQEiP
	aO66sTnjAkMDuLEAVuo5HCV2Iappu6hUZifE+SH1GhvodQ6WIXE/wAaip0Sc60GlvCdY30rAjra
	eNjWaD1FAsofSYpv7KmQZIIQmUJU4snEfdMYUuWvOyOg/qMn2BgziEfUbOmxdeIlC06nL7dVFeL
	cvatTS50eI5T+0Br3DUW8G7RmXk6Kte3W7/Ni/qLelNHOaa22iN50P2XblL2Q2cZfti6GfawzKL
	KVicRhyf8wBwz9U21ibBjSjkrOWw/wS4H4j3kukcP4nklBI32yQjWDx6HAcfHAvOWmKaRRqStMH
	wsb11MTF3t0BfT8X2EUH+wuQ2kioC/g==
X-Received: by 2002:a05:6214:1c46:b0:924:83bd:8754 with SMTP id 6a1803df08f44-92483bd884amr61750066d6.57.1797816229451;
        Sun, 20 Dec 2026 17:23:49 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:49 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 0/5] slimbus: qcom-ngd-ctrl: Fix teardown and SSR/PDR races
Date: Mon, 21 Dec 2026 01:23:32 +0000
Message-ID: <20261221012340.24138-1-gyf161023@gmail.com>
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

Patches 1-3 fix use-after-free of the NGD device on unbind and
remove: manual unbind, ngd_up_work and the interrupt. Patches 4-5
serialize SSR/PDR handling with runtime PM and system sleep. Patch 3
depends on patch 1.

Based on linux-next.

Found by static analysis and checked against the source. All patches
are compile-tested only.

  slimbus: qcom-ngd-ctrl: Prevent manual unbind of the NGD device
  slimbus: qcom-ngd-ctrl: Cancel ngd_up_work before removing the NGD
  slimbus: qcom-ngd-ctrl: Disable the interrupt before removing the NGD
  slimbus: qcom-ngd-ctrl: Serialize SSR/PDR down with runtime PM
  slimbus: qcom-ngd-ctrl: Serialize system sleep with SSR/PDR handling
