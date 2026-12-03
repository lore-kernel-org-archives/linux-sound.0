Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267485;
	b=Cjxc3KABabzkXHXW0PlnN2ndnXI90uDvvDeUdzC1Gluo9CQr5GWqtwu9nqr38AmCrnBy
	 mcNwR+D0ZmRf9JsSkwtk3O59Yrzn4mi6HDuA9mybtXQa97AOTILYUw4nI0ELXFi+tbq9D
	 jDgokBqC8ABXUfVc6g6HZUefi1kE99WVWkBAL0CMTIsGWx8O9aONfoslt+9TQYjMz8wAA
	 Hei23dkfvAM3FIAQkC9HK4bEMdYfe/0FJkbeF9Is1stlx2nKV/3SyIbPUz34OfY2+Cord
	 RuIKabPa5u2Nv09u6RmaGhbtfxriMKfjG0ErL1vLfBBQX/plFO7iqmFiSS94BcvA19w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267485;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=clmJEs+BAmNJiFSwiDAfMeZHMuRKlKQda+fmOI944Y0=;
	b=0R7hsTfylg+o9fuooayHRtvXmXIpge4jMEZwjII7K73PPkGGZgu+g01KaNzlCxHPZX46
	 WVgXdKQP1L2usC6TcLJdcvbry+EvK7rNzEYYTPxYWIkMvLPihFCcDHfmxEyllMqtEw9FM
	 /iONevAOFmF6O+YrIFuP5MFT4FogjJ3MkjE6SBHI2cR2ZEUvkNpb4s9LxYecoN9VAfsUx
	 qvLrl2P+A9zBWd382zF0752r9bNh3S7V/X/gnQCEHiXdnJKrvI2vVWlq+GC6j1CDSwdTR
	 wZS20QVVKmz3/LvelyfjO4EQ1yPnGqe783KWjjJxn2txrYQnNUijE8iMMda43MNdohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bgXL88mj;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08349606A68D;
	Thu,  3 Dec 2026 03:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08349606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bgXL88mj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=clmJEs+BAmNJiFSwiDAfMeZHMuRKlKQda+fmOI944Y0=;
	b=bgXL88mjV4NdSmAX3hIHR/Z6k9NLA4UOoq4VA/O3z0IftRY0D/FexSxLfqSks9
	5nzskyCnOFX4EPbGLiHdPPkRAjYiZPyxd6f+w6q38nEBFoGVwayd74WCHekpyBZr
	RToeRMdqgmNv1Fil2mr1yMEgx1HZTRcNswamnmtR6wjFk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDXPyO33RBrDtX_Lg--.18661S2;
	Thu, 03 Dec 2026 11:10:48 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Mark Brown <broonie@kernel.org>
Cc: Pengpeng Hou <hppiscas@163.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zhang <zhangyi@everest-semi.com>
Subject: Re: [PATCH v2] ASoC: es9356: defer IRQ readiness until cache replay
Date: Thu,  3 Dec 2026 11:10:45 +0800
Message-ID: <20261203031045.46006-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <fc5d79f1-c83d-4c3a-917e-2dd2c017abb6@sirena.org.uk>
References: <20261014032334.12227-1-hppiscas@163.com> <fc5d79f1-c83d-4c3a-917e-2dd2c017abb6@sirena.org.uk>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:_____wDXPyO33RBrDtX_Lg--.18661S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruF15Jw4fGrW5Wry7Cw4fuFg_yoWxuFc_Wa
	97tF98Kw4DZF4FyF17Cr1vyFn3CrWq9ry7t3yvq347ZrZ3CF1fXr10vrs09w4fWa1YgFnr
	Crsxtr1I9w1DujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUU3l15UUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hiETWsQ3bghewAA37

Hi Mark,

You're right: v2 doesn't guarantee that the work runs. The interrupt
callback saves SDCA_INT1 and acknowledges the interrupt before testing
disable_irq. If it sees a cascade during cache replay, it can skip
queueing interrupt_handle_work. Clearing disable_irq later doesn't
queue it, and a subsequent callback can overwrite sdca_status.

I wouldn't rely on another hardware interrupt to recover that event.
The attached-device path needs to retain the pending status under the
same lock and hand it to the worker after successful replay. On failed
replay it must not advertise readiness. I'll keep v2 on hold rather
than treat the flag move alone as a fix.

Thanks,
Pengpeng

