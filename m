Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822183;
	b=UJEBAbTLSsIp9rgq8mhWTchSK5FXi4WX882Zv5USFHjrh84xxaXWOZ+SfBudY0+iCr9P
	 BdmwKHvg/5XcfmgA+FxDHQL33X+TR4COUlGw76SqPbaZSgh38j/U4adPMWlRmZBjGby0E
	 Vipx+V9TtAKEmVEqQ8QwbSq0PsyoG15HuOIya//YGBAsAOrix9IPX+L7384dzbiAZP9H/
	 3pgVBlNj/YIeEA2WGISK4/Jb8x50Ti2zC0ZyT6tKnlfjK+yellpN7PpamVIUzVvLi04SQ
	 Nhkqt4lWYe9WfVmsI7y57NryeCHvxhL6uE1zeYdjMoKRv3kg1zxkklnvXTXqs4G7RwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pzSZoriwd06xJfplNZ7VOToAW8aAmfRyzILQoXFIToo=;
	b=t7QU60CbFgfPn6fNnlpqppSRk7ZXulvuTt+Hz+VNwVpyUIG2l3L+YwYYw0pylX681Xug
	 scg+rT2P8kk56Saouns2iN5MGUjbWrdZRX935Sg0EmVueolcR9oy8xTD1/MlzbKWE/A6y
	 TbA4w+rueZ9NHj8VvQS0uLzjI4+nt51HscHKVmd+tvdX8N1nOs1/MxhOO9Pqb7hUqEoeT
	 hK1zPgfhAzyUvxpgL1Nm2+/s/jOuAj0KwUWJnZJg7DDfDWxCWCxZTaQBGZarBFzX5dlZ2
	 8RyMU0xxulTLOiDcxoC5Uvfu7BUld16nXF+/1ZYWrSfyT26cvfQwZ5E8PKASXT+rXmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBhrmtJM;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E17606A332
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 03:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E17606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBhrmtJM
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-48eee44b908so2390662fac.1
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 19:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822182; x=1798426982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzSZoriwd06xJfplNZ7VOToAW8aAmfRyzILQoXFIToo=;
        b=lBhrmtJMi/kDk5OJzU0PjSmfDyn5gOdQ7ZxKCXEvkB79X2OJ4lGXZnfC+2YEniT0jb
         25oWQ8dptiisIY1NrMfNrw5jw1XyH9HvyLuv5ofz/pveTQV2R/4XHlctbwOa0BeJe3DP
         nEeOvubS6Vq9YulzdB/diIsH6Blv6UpdV+QDW6kFCdRakvjJNTmi8si5e2zwUtUa0hBB
         o54L8z2rodd2dNuWdWnwAtvYszvDRDM6mUMfb7NaMkckOgo0X591BX8uSL1EVy4fpkdm
         SFrsaov3ZGNADOMBDVwqItnPSKCMLjxv/4uPfKc9ncIMqIVhsoO3OIUSxF3zJyh4pJIM
         pzMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822182; x=1798426982;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pzSZoriwd06xJfplNZ7VOToAW8aAmfRyzILQoXFIToo=;
        b=FN1aaFAbfczoLTf3FvvY4M9mQxVLc8CM4gsbChqgfzKOmweI55vajZlItC2Rtf47PC
         kcmnthh42xC/1oRgWzv/bqpyGo/YWsiBfnYL9m/if9v4rJDcSR5vPY1iKKaWZvxLmicB
         PFlVUD1Z9q5rW5ZFTbBw+Z7OCWavr6eR/HIPYdoKD3+vFci33n0Y5Ie1p9WoeY/Cg6AN
         WUJeNwq1oduVrbhR8uZp/lPrtQ5ehgdiyYYdJfuV/tP0zjhRslREtCTQDs+S6PIiNslm
         eF2AwxwNT0hnusMUuFjIeOD8b/9+5zUVRYGNkgZRtgFFMBRXlNFBLgX8yrzBLQpG6ypt
         r+fg==
X-Forwarded-Encrypted: i=1; AL+hErGDVK4zaQKOPOdjI6eJka34K4+24ww6yS6ER3pNfmKKXZ/ok4nvLdXuVfChVojtZcQGlYqRzCi3f6Imug==@vger.kernel.org
X-Gm-Message-State: AB4q+uFn6fL4NGpk55mgfwNawtwVpfoE95FFr3dWp1oEDtRTGw4vr4eB
	G1TI1LcYGh092vZM+IvqB8EdGhy0rNY/JJMkRNThGIaG8XtaDdgK4NbY1y5lUxU3xr0=
X-Gm-Gg: AZFdTZdY4OBY0H6iSRXDAit3kIBpCofYAGCAnbkJlJG4dVJyqc8NPeJg/2Op9La4rZP
	OInyG/phoSYa2hwa37smyyV+VqLXzvcNfGze3s7Htp8diWU747oLtzALTgtyJab6XQvfgBgd2nq
	9jmY0L2S1NTf+V3ijcfHlJSpde1GgmO2+9tkwBGfQBPzhbtBiDU88PuzJ3s9z7MgcFKetx3xxWQ
	7DVK+S8GriurWFhuv6c/pAP7ejuC+l3RRvvsr+2kmDmn47aAoF9mI1hHwUo9B85wPGzrZXVjMUJ
	KWeIbvQ1w/ib7dR7h1BSKLeXvWMtuXqYMC2uLw3YfB2reGU7hoqwjKLrMRziHzQ/6ADemM9k6nx
	O0SWhu/t1axbl1tskVFUDe3xeHKerYNH1fnTz3Va4Thf/ti8Zya4MS/hlqwvHnxH5WaLQHDu4Gc
	+P3VNbDbpQlVIabQ3EsgaURp7DC/k4t/ezlO8laoOotKNjpvaDOf5TVMsze48sLX6dFw3Wl3j7Y
	lHv7RjYVeln/brd7j4K/pl0r4jFApcKU+M5+OUI8kMLrLu3Ic9mNxKmSmXQsnejQzFRCzvJ25V/
	o0HehFaG4ZQk63dtIKYnfh89xsNXPpMvWqsgfoo6tmlNVvynMinaXa201np8V3m4xJvw
X-Received: by 2002:a05:6870:e92:b0:517:96ef:94bb with SMTP id 586e51a60fabf-51796ef98d1mr530548fac.44.1797822181515;
        Sun, 20 Dec 2026 19:03:01 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098a3e0esm6195652fac.3.2026.12.20.19.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:02:59 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Christian Ruppert <arc@gmx.li>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: Re: [PATCH v5 22/22] ALSA: mixer_audient: Restore cached controls on resume
Date: Sun, 20 Dec 2026 21:02:48 -0600
Message-ID: <20261221030248.45154-1-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <aybHcOFFcah1jaot@khmer.arcnet>
References: <aybHcOFFcah1jaot@khmer.arcnet>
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

Hi Christian,

Thanks for testing.

Since the restore runs on every runtime resume, it sounds like the EVO4
crosspoints can hit this race in normal use even if the device keeps
its state across suspend.

I agree that fixing resume locking should make the ordering patch
unnecessary.

On the status-interrupt race: I believe the proposal to call set_bit()
before get_cur() exposes an unpopulated cache entry to
snd_audient_resume() even without the ordering patch, and clearing the
bit on failure comes too late. Until we serialize resume against get
and put, we need to distinguish a transfer in progress from a valid
cache entry. Once the resume-locking RFC lands, we can revert the
ordering patch and apply the interrupt fix on top.

I think I still prefer the ordering patch over safe-value defaults.
Resume only restores cached controls: on both devices, the mixer
crosspoints start uncached. (The iD14 write-only controls and FU 12
already have probe defaults, and FU 12 holds Main at 0 dB.)
Initializing the crosspoints to mute (-128 dB) still leaves a race
where a first read during runtime resume can mute a live crosspoint.
The ordering patch prevents resume from sending the initial zero and
closes that window. A concurrent put can still lose its new value on
the device and in the cache until the resume-locking RFC lands.

How about keeping the ordering fix as a separate patch 23 in v6? That
lets one revert remove it once the resume-locking RFC lands. Or would
you still rather initialize the crosspoints to safe defaults instead?

Also, I will update the v6 cover letter's Tests section with the EVO4
results you mentioned.

Thanks,
Will
