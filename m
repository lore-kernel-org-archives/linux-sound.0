Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346406;
	b=UJ7saWNgqLWLarzugEbbb+GQrui0EXJcz4H6gnWhv0NRmRejqVuZCF0BvvMVk8AMf1TM
	 axeYAOkAVF5lfmMaIuf+0jkjv1cZ7U0La51jW16cIxSdOwku5onDlQb7AqEC2f9MYwY5M
	 n8IyKngBgCi1B+rffoNRQfz3cTuvim2bCu3yztcCPF+lvb259jaEKVoUVKosMD6sd72uf
	 Siv2DVJwbhI5hlIr1p2Hk+OoMFN+F8CFGKz4/540IhWsCfmQeHvDPEbuxIV4ByYNMzUFw
	 kLN31tNh55ahm5ng2xh9uj53QKy5hNunpP4x+q20WqoArCsoQV709XESQvOe0uqtY3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d9rE1Tg9o8HVJuhxbQiu6JAQUz7k9Z/0gJEcQoPZ6zg=;
	b=MsJKIFhA7BsjUtV1shlagg1mRTjSti3aezk3sy8lJYwiyiQcSLr4QAOL7koaOGLFmdQS
	 +8RKBR+eQAozBg2dBZkiNF5NTJuoe9I0xrL4bdcugW9638ekSMTk52sUDG513A8IL60/0
	 ba8045Uqv8sCn+vNqy0yQKyd0o/8YGfJeWsxgrRQ8qlR26uJqXTga2K0ShjN+Q6z3UhkG
	 t/8Xv3qOHnS7vbeEC7mAf1HoHLo4esLqBkAoro5HcqdBRW6RMrhMslj+v7PZ0WJrJZmuJ
	 phGHbllcq1d7G10icld780aehaCXtBDaQm7uPDK7wfCYuyoToyFXgsBel6/QUEhV3+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIurAobI;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501ED606A322
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 01:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 501ED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIurAobI
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f02f04a426so1462335ad.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 17:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346406; x=1796951206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d9rE1Tg9o8HVJuhxbQiu6JAQUz7k9Z/0gJEcQoPZ6zg=;
        b=HIurAobITv/pBazfn1q6b8JrMXLxGlCLwcmSQm+6y3wdhEUQP6m2y7sE+aCCcnv93G
         3gsYA1F09v05fzl5FK47bc4K37SeHgkeBR8+i2tqKn9Fzt3hsmyE2URwTvL89qptf9+h
         RfYfJSTUGB3iO0Ys2S3SzxcElEnJpOHU1U/seaY2B6nT3uZaZ63alWdd4iPuUHzyZx9W
         sj+mbiqd8TxbKXsA99ExVOufupKUgKllTYdbZDvMP7AOMQUvpBKUYoPp26kfyZql/rSN
         pDdor3QMn3ntbcbOQF5GQ7mPe8RceE9hh35xB7c2WmRSlZbM2q+rCyiG5kqJE6jd0gUD
         2h3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346406; x=1796951206;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9rE1Tg9o8HVJuhxbQiu6JAQUz7k9Z/0gJEcQoPZ6zg=;
        b=GXSH7wGXR1DMTBSjr1umBoY6C3OnE0ze6qcbgyJ1Fspy7uhj36RD16FeCrdZDoi1Dt
         /IkQBOcDigXcdjvl9rEwmGa5oukCAZE4KYTP5vO5UeasHO51uJwGe8fLMOK6CucPq1ED
         /2F5ZRocGjLIzp2zu3QYNdJ6V/PvWzSy7KLWkv00Dt3LFriUaeciY6Df/tj1qZ6JTZxI
         SN/+U/KFb6GX4Jjv4raqq6BhqO1zbHejDdyE59j19ZqNmOjDmjlRFxVFUdbLZZrIm6Lm
         29S/wHeXypMSlGJHoPQuPgbExQiG3+ZmnG5Wbf4YJ1a2idgQRXYlDFk1/5PpH0/Mr23e
         MKNw==
X-Gm-Message-State: APuU4Z9Obwr4QI2/BYMrjGUfq9uC2UiV8EED4Gh4DXWUOzFdHW/tgGaN
	NUc25kBXu36u++XojyfN1smVq+yaX03meq8YVQ5KNAQU5/NUwVRAkI3U
X-Gm-Gg: AZFdTZe7szxSmFo4mWofOCM5fa887xq0Z662IlngC5gkzmeW854X0ov/LcnPz2cH54q
	wPZzCA73S92Em8aFfA5H5buW6QCDgTXfFxcmEzephWk3Oxqh3c0kF65/L9gSHAi2Z1mPs/M7uGH
	M+WmujyxJL5BAmL41yt+VdH2mVMnVC+kVJptAEheZN0m2RbQKEvgvhcZrkQcE+K9ih7q32m7B4I
	bSxEa1x3hU9v3/6hb+mhrq7EWtt5XSaq+9+QOAJS5S0zGe+WuVqA8ZOEBtYx6/v94su6bVJvYVp
	NNs0Pf+LvqLjjQ4VVtyFTMqcZKanXaOw0V32lHgRY76OoM8vAmuhH2QOBhk8cUd94d6iV7639ff
	9JApCTRkU6bO5dBZEz9tPeHeNhBQ7SE8toLvLYpYIWZWWnNWOdKF8WeDShHpLAr4C94eSeehuz4
	nutWAfQdt3ULGlvx2TtirDZK1FdIq4JbFTIG6gcRY4R9cEOzJRZKocSDiAx3ejoIEfpAuedROpd
	CV7msV5hg975so1euWB8jx8mt1zL1wxJmVv7X1g+sQRgxm6wXIF5lS+EyfHop11FCVifK3bLCKC
	BeXaQ3I7aCsGwJem6XmJ6AYDyJvK4fcHwwBJkGGUuhlgpjCPC/1Q85+h7pv4yqbkeshEkWTd2Ig
	uQpQMC75PmEMtWQfhftgQo0L3uXEJNWaqmSrO5oMRCgSO/Q==
X-Received: by 2002:a17:90b:4d10:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b5e0649161mr295296a91.18.1796346405637;
        Thu, 03 Dec 2026 17:06:45 -0800 (PST)
Received: from localhost.localdomain ([183.96.175.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef80sm428128b3a.13.2026.12.03.17.06.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:06:45 -0800 (PST)
From: Joonho Lee <mynameisjune111@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: linux-sound@vger.kernel.org,
	anton.yakovlev@opensynergy.com,
	mvaralar@redhat.com,
	tiwai@suse.com,
	perex@perex.cz,
	mst@redhat.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v33 05/18] ALSA: pcm: serialize linked buffer actions
Date: Fri,  4 Dec 2026 10:06:39 +0900
Message-ID: <179634617928.15491.11328437719356026660@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <87zeunx4t9.wl-tiwai@suse.de>
References: <20261113-fix-virtio-snd-recovery-final-v33-0-13a934ad5ece@gmail.com> <20261113-fix-virtio-snd-recovery-final-v33-5-13a934ad5ece@gmail.com> <87zeunx4t9.wl-tiwai@suse.de>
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

Hi Takashi,

I checked this on for-next branch, so I'll drop patch 5 from the next
series.

Thanks,
Joonho
