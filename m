Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065909;
	b=2Poob9c3Oi+ySSHrv/twvV51XsXlqjjGEYzD72giN9OSmbW27uBZPbs922a1Ux/XUZnG
	 5MJJjjWG+64VRS4YkecE0iR4DxYgqAVFGdsNFUYpzAR0QHxDCE7cinmeDl9W3Dmn/qGCC
	 xS91F4LyxgO03tbAgZXukSDSc56q+F/qg4CyH53NezYLigzc2ewkJWncq0q8eWISY1fVL
	 ehq6F+7OuhBAGjkHvGP1iOn6Sg4Jh2B6HAEUWbVUFtcr6SamMC7RRz1IvU57v9zNhswlW
	 yovXdzt5T83CEHKZpm9PgEQN8EwaXVLc/wXoqMPxwyW4cPMi7hTsjHMAvfw9L3BCarg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Cc:To:In-Reply-To:References:Subject:Message-ID:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UDk1MH1p7bV3pC2L98tfUMakPQhmioDrx2rqGgK9HvI=;
	b=Z12oWBF6oyUc5F1BZ06MmD1djWewpLxKOuhEoKP+F/oiTsdj3hK9/y5By8AdTu7+xDAD
	 3oU7+6LyeB/vHaMUwDhrv2NW46dWDRqbbmylDob0dUUtOp6Iwok+QP6pl8C1EiK1yJs0w
	 adcwlWaSPm0TE5t66aV+ER3SWgN3/qM36ruH6sXiNTGrYgnZGWUXw07pvryVJl0YzXxn7
	 +KJ5oQl/A4SSWz4JJUwNr6m0nOJjY1CjLrZxtUXk+moeE8SbQCSoVNkoGbFKsGx+vhbmJ
	 P+Mztd899lEFuFLfYP7KB7bcz+SnDS/0l3BQVX+GENMwiXZq45w8zpIyJvM8n65M5Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zs6GzsMl;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B89606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 08:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zs6GzsMl
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso942461f8f.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 00:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065908; x=1797670708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:cc:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDk1MH1p7bV3pC2L98tfUMakPQhmioDrx2rqGgK9HvI=;
        b=Zs6GzsMlxPV6d1cBQzU3AZJqzzD05yzGOPk2j6uiu9M7vEsW7hlgNHqqq8hKT1tAMO
         EDincCBHZYrx7pxbgVln48/cQitlLQWHyNR3nPSgHOmAbrwimpEyY9m4wwgJIzEHROqV
         bFYO/WvaNU2j2UgvORFBTxxZON6hKcu4ITZ+u5kiTp6XfP8Fi1vgxClgRcS1/RnvXGUZ
         zZLbAqe7ZlCbhCBzKB7DnsP564iPB+DXA8uu+SFmydPH2HfslfGJ8takSqJBDjCx8jGA
         ocjWMVw2liGjqdHdkzDxwZh4aVBlTHf+MHixpZTYcHOY/odJcoQ0VIh7ho3IYENX8Um3
         KA5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065908; x=1797670708;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:cc:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UDk1MH1p7bV3pC2L98tfUMakPQhmioDrx2rqGgK9HvI=;
        b=BF3zPXzhl0b+koJQf/gYL/EeldPlUYHq2NgPc9yr+JrMG1RCUuNSRxEr3mWy8yviwK
         wHkBJGlnZN1YtXmrtMpqPTbvvqW34qXxWVX+Q2T881kNH+VtppanyHnc+h6Jvm/gcLjO
         pEcd/mfaH8RpiIpkQNOpj468xfjbthmVSS3hDhOlFsM5EDdUfaIWiLXL9TVNqsL4v3N4
         TlzCc160MoZG224yWhG9NPgdJ5xUSCV2MxCy+Mo15qhg7OTXCX7L6GPIh1U5i3eb86g1
         dAtVO96tU/cnCvYLeS3b8km7oCzMgXqa8jRxXqt+meJ2Z7EdgyjnxMghnx7xn0IhrYy5
         hfnA==
X-Forwarded-Encrypted: i=1; AL+hErHNtsXtoTbkpx34qAp9rvhbcQ6+nUOw7emsf4ZfaAqw1nB13cH7FtQrNj9Hs+NoIVbTAfPZJu6pAfDPag==@vger.kernel.org
X-Gm-Message-State: AB4q+uFE3BMLmPra5W3MD6wUzOBJ31SyEpG3QgR6TAPRwh0+h2ijGRFO
	dIvcVtHgEKZYC7zlZ/IGr+qd5pGn0eB3/BvY/JlwcNgsMURKC9iQXNgo
X-Gm-Gg: AZFdTZe0ofGKDBydTIQX8xJU/URLlYUsw8Mz+72uqq632GrbfD9Z3f6Bo01xZmJTbJo
	Mcuekc3pxV85E+GgXldsaqylQ8XUptO2nHXmWfBVYZj6wN8uweYhrpYPNVLxzKVK3VYfJQ6x1zn
	HP6Z8fz3SkvLbEdez5E0yzHlOXIcScIYwgfe+iDjYqqOEClzZ55wDjhGeQivd2T6hl3TjYv9dlj
	Kwk/2HgA3y+IxsxUgw31pPW8u2f/trsUmC+pRt2nVTeefx2UEYfEOgD0SUOygV7cDfddy+P2dR4
	X3t0Abi5Uc6KBWftxPfLz1pTzxsWG3QKGXaP4t7r47JGqY3xBXfbPngZwrHnw8y6vgmssDzbOOB
	Voe9Zx/S6Wh4epmhzufr6EpGC6p4fC17XCK4NMJx2ZwrQ7uKCDfx4F7xGkNJawYjS+i+IW3FjYF
	pMxkb6raX/sJ+a8cPdDzkTt7gpyegL8YOBrjsLYJyIKEhOuAZyXtwjlxXQpGJ0HiiqNy/ahlgkO
	oKoFVhErc6L5+XGU0mriBCgsW684dbncabKyz6TAnwI/uTo/4hZ7KnANyKqAsT9MkfMKdqc0rbr
	hekPm+/D6Zxo+2YqdL2ccjDMHcWOgTBYAhwE37Vg8e0GW85rci3H1KTnNxCKe/7mri7bIA23Ts8
	ta/u9K7d3ioIqQvxJbHsigBflQDvGbyp6bilCwBybchoioqWRZe6jALwS3k75wEWwOgAyF3ytS7
	W33dGE+PmI/00bLdyeE68=
X-Received: by 2002:a05:6000:18ab:b0:4e1:936b:e14a with SMTP id ffacd0b85a97d-4e4b4c7df18mr3538483f8f.9.1797065907493;
        Sat, 12 Dec 2026 00:58:27 -0800 (PST)
Received: from [127.0.0.1] ([2a02:8109:8892:b700:a1f0:cfc:7b0b:f17c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8883sm11266598f8f.56.2026.12.12.00.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:58:27 -0800 (PST)
From: =?utf-8?Q?=C3=89tienne_Robert?= <etiennerobert33@gmail.com>
Cc: <perex@perex.cz>, <tiwai@suse.com>, <linux-sound@vger.kernel.org>,
 <mrwillporter@gmail.com>, <arc@gmx.li>
To: "Takashi Iwai" <tiwai@suse.de>
In-Reply-To: <87se02x4m9.wl-tiwai@suse.de>
References: <20261211-id14-input-gain-v2-1-ff9cd7043a39@gmail.com>
 <87se02x4m9.wl-tiwai@suse.de>
Subject: =?us-ascii?Q?Re:_[PATCH_v2]_ALSA:_usb-audio:_Add_fixed_input_gain?=
 =?us-ascii?Q?_range_for_Audient_iD14_MkII?=
Message-ID: <18f075eba4372f8a.cb893ad4395804cf.8525fa31046f8905@tower>
Date: Sat, 12 Dec 2026 08:58:26 +0000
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

On Sat, 12 Dec 2026 09:52:46 +0100, Takashi Iwai wrote:
> There is a large patch set for improving iD14 mixer support, and yours
> might be addressed or integrated there, too?
>   https://lore.kernel.org/20261206164605.3509988-1-mrwillporter@gmail.com

That series covers the iD14 MkI (2708:0002) only; the MkII stays on the
generic driver. On the MkII the FU 11 gain control reads and writes
fine and only its RANGE request stalls, so this patch just supplies the
range in the generic path. It doesn't conflict with the series.

Will, Christian: if you later move the MkII to mixer_audient, I can test
on mine.

Thanks,
Etienne
