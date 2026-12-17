Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489867;
	b=hKpPao4prrwf5fE/uJMq5k8l6DrZ9DhWHCxyVAYicYrcs6xeJRhKpGoV99s9Je8ID1VH
	 Y7gEvTPYdQ4TyFgU5JGeP+M48pYX5nihW+BGh2CmciZX51vzgyjTILvFczgc6jaUxd7ad
	 8uPCQfzWwH0SYilC3FKfDKmUp0Il5iSln1P0eoQrAdjE/0Tb/lZQgYobX/VayZe37wf+6
	 BNe104sqYFZLMTbRUdrx9Gr7EfGk+Jsa8xDGo1LABncq0GhcCyIS2vpblFTeGxOfjLAMu
	 3tfVjq7QlQi/5Jke7o8g6e9whjzMO5Ikl6OfxiCMyMYM2qi6ffEG/n0wSRmWXeMZing==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vlYW5+JvdPe3IVvFijzYx2atBMEPktY5q9IG4GCmd1g=;
	b=YDk5SPRvCgktnx50uqzubxRUnOB0VzstAPrAk5vhAn9nNcr7KbtagRjrh+HeZWAVtGS1
	 g4VoakBWT9RZDIxlKfzR/3WjTIgYl8Jk2lmtu8QBKLHCtF0WeSRtnGizpl/+oae252jV/
	 nSjmhDGnCFkW6arcKXUP6bIs9nQzIpqyrvwFesIO9HoldUZ4dBHL4DLs0H29zZrpeBXYG
	 geQTVzRELMyTtLWHDnM5QFU92vMMEqzLQgLU8tkv3tdgBZbzeC+cmOKNvWzE/J7f7E7oi
	 PCo6lGGHl8LnBUwu8p1W56zIcZMs9gxG87Zmiq6IDNfAOvNRHGeKrYV3VOVuWg5504Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryt3PPxw;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFD4606A321
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 06:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AFD4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryt3PPxw
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9213922de73so4451286d6.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 22:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489866; x=1798094666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vlYW5+JvdPe3IVvFijzYx2atBMEPktY5q9IG4GCmd1g=;
        b=ryt3PPxwEF7tc8IyDj0xilCLgtwqHjEQpKTPegNYk6l12dGbpbqQPQVGg91cztvKyv
         VzL0RhdWmsPA482T1lfMi6i/RAezF0vZGKIdGl7glnDtsKFUG7GWeE6f1NAHVPBuLwNn
         fQ6eSt4Xi6oT/zdaq1Y7/O0PO++FqhtYuuQnX6nxCkV7OXq6x3QB98hLBIPYJaKUHzQS
         emXNdaltv7ZdhiE+slRWLlDkYC/yGNHi5epCXq1b4c8GipUoOsZHe+9FgzP714tVvK3d
         cebaYo0XVdkwxQAgYVWrkETFocdyhj/iDdZkGs5Gl+5d0Wg/51H/BBFPT/44V+XBIbzy
         cRag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489866; x=1798094666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vlYW5+JvdPe3IVvFijzYx2atBMEPktY5q9IG4GCmd1g=;
        b=HxO/zC2GvQF1fJy4sA8tFhi7GoEYZWDb5MwEOTUSNadwwLXN7JxoioITNG6WKrk3Oo
         PxwoFWdPjoNZW9XTCITF2pwufnaVGsupziCuQu5npmmiVCb8maTfviiPtEEf9fOiynj5
         qCEEuTz3JUbWE+yc/+TbJYkz2boDVYDZLN1gtKo3YqtAhtKsJHhVlBuPadKXPXWP75qL
         Xdvj9+SDq5qAJdfq5H1HQRMbUzd7GOIb4pXRjy1oV5WSu0UQuDozqUNp+djxVrwgR2Uu
         AWchxOUYjTVthuRdDuPcDNOfuSdNNnLiUaoviNLznEd9rwR9ULUHc7b57oYULASNU5mb
         5w2A==
X-Forwarded-Encrypted: i=1; AL+hErG8tNZGs0/mzsJH3afrP8ZspG2FpZW3mradAKq4bPTsbIvE1mApqNLoRwGUhKSDSuA21c3LzMMAUEHJRA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH5GQJn0e4HGILJHBkD0uQetr3Nw11tXuHGjRBhCYJ7D/gcYECT
	wvJczDRX9hrcVDNVzbXNe0w+Osp2oQesl6o+wyTNraNH2iDad0Pm9Q2L
X-Gm-Gg: AZFdTZdbDM/QWjk1GkAmByWD9V4BhlECvQ1KJ2+h4AMbMLFK1/ruOU8YN4MD+hbaUVY
	7c9HPu5ipZlv6d/lQv5UO4mIL3g/eeHPxz2PNAFjk26StP7eR+YY0lVz6bhL0Jh9HlRWMkFEjZv
	x16iRbsNdlSF6egrb6wMCDJRSHhnaA8rmriVygoGOC0EzEQ+b6wWOX8Vz9lC6wmbtPElEz07v85
	jRdWbH3zkRevI2JyUA0ibXo6Y0phaPjS1G8kuTM48ITXlNsuelJarFza5QBpslUxwMDKuYode1Z
	nxNhBzp+V/J1Qnm48CSsNp3iQwom2j/ipelPlrnLZpQxwXTSvkWIWkEl7fLQW8OscoaB9Nj9uIf
	qV5eW4iCKyKJitERJVEGBiGY/y4KOluhjRmu3cH8l5m6blut01PLnKkO8+Ow8z+JmUVsXhSTnc3
	V6xM+pAZbTc6q5Nh71w//UYZjs4exAVF3LzgSQc7odTQNekNRlum6WjTN69ZqT8KWfFBppH1FX/
	oSMRXq7B1gCfPTuVKTJnB9Jp+yzlgrSyxzGnXg6b8JUTQ8Y+9QigOfaSMsl3jzJeWu1HwRcWNFW
	ClCE3NmT1AwrhhgoVZEK7L9dPmTtnTF5Q3R4lCjn5D+NnCrrZMSP2QDQEELSpgTueKibC7J5Rjc
	XCbIEwKLkpK2uU8TY+dOfCmqlM/bb
X-Received: by 2002:a05:6214:2249:b0:924:435e:e2bc with SMTP id 6a1803df08f44-924533bf377mr15372826d6.36.1797489866092;
        Wed, 16 Dec 2026 22:44:26 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581c88bsm37009126d6.26.2026.12.16.22.44.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:44:25 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Michael McAllister <me@michaelmcallister.org>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
	Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] ASoC: qcom: q6asm: fix 24-bit PCM level via media format V4/V5
Date: Thu, 17 Dec 2026 11:44:18 +0500
Message-ID: <20261217064418.51891-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261126115738.1765949-2-srinivas.kandagatla@oss.qualcomm.com>
References: <20261126115738.1765949-2-srinivas.kandagatla@oss.qualcomm.com>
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

I tested f29b683543cc on a Xiaomi Pad 6 (SM8250) running Linux 7.3.8
with local DisplayPort audio fixes. I played a 1 kHz tone through
the speakers and over DisplayPort. On each output, S24_3LE and
S32_LE were within 1 dB of S16_LE at the microphone.

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # playback
