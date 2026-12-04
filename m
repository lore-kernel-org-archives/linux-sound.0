Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346220;
	b=Nm307kK1ECDNeVbTirGseCZwTvVUL0z3BAUTteOwmR7L4xfXUXM8X0oYSYTZGjDTut29
	 0JsfcimJBQnLTAPoNcy/KQXzygHtQ9L5cB+9eqcH+hEHddX1vdnMefzi8+wRE3T2Xc9sj
	 p8UThox/x716VRvxdG0suZQ3J3uMO/Vx+Iy49flWTLBtx7JErvgA9fA3bVRgAoUMGAgOU
	 vVXpCI6+ZiWlW7iPMw3tlgIB23XcQutWblO4q0NfjADwTK2dXq/ikbeg0uGFt6ZK1Zgnx
	 CLDgUbBO26IlrwZPbPLv0gHuUx/B2D/C6TbGGXkUxtBw+Yd5egw90AB2X8QxgeX7MeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bl66oT9BrgaWwOfzu8XsIytj1kZnUNsWK4U6vcyApOY=;
	b=DNph8yKpDODMHcnW0N7I8ytb2sWuT6P4Ggjb5ELRRXBAWvqLJOlZnddsObQ3nIyXWWZd
	 HFWzY0Mo+sP4yXrbY6cmtY3bYzVnSWZaiVr2ih2yMDpxKSWYDO7HFomyH9/O7+KGNiv3g
	 o25dV4AXfi696J5E2wRX5wbbMPEzUwArUPqv4MfPUYfGbPEceXoynoZEe/Uy2682YZKna
	 BGZeFuL5RNuQ7FZXKeW3LXgEBz/Khwp2re36DKs0F8NcqedI5R7mN1mAYdFI7sMAomdQt
	 z5KHsye0q9uSJa3axFNwp4MsOotlao4uoaqebiSGx8pzw8GQd4Q78Op1GGOLEMvsQFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMwVW6e7;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0615C606A334
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 01:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0615C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMwVW6e7
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0918f9e6cso1920355ad.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 17:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346219; x=1796951019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bl66oT9BrgaWwOfzu8XsIytj1kZnUNsWK4U6vcyApOY=;
        b=xMwVW6e76spp7pKcfRPU6wtLxCeBgIaVHcfaIZGOv/j6qOLtNbHPgrrZ2ve9QqPpHz
         lklvWG3KX+VuNjDE2bTzK/aqwClRoLoFeUSI4dmqFPzl/ySrCthY/TwArpPge88lMigz
         Oyqnz1ParjUVLMglmC7+70JamrnlHHCJ6CInrg3qfKeoBXcUqdhCTqF2IfUNbyP6IbH1
         k4t5xUNiNJ+dGjVxFKlgFIfNB1BuRjp0n6vla1BOe6hksFh8JMi22KGuiNQq4PKID47f
         eMC35baerYMk4pkT+hKNNTc0jhmwCpZVWDMY8y9ZUpbgsgKWduK9gwSsYDEhQNrT/2fl
         kNLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346219; x=1796951019;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bl66oT9BrgaWwOfzu8XsIytj1kZnUNsWK4U6vcyApOY=;
        b=v0pDqqwau8oT0989j88xF6xlw/Zz+GlIruJQQStDTKrXrn/ZAbsWxBVm/p6VqMLUTv
         WxjJqLgmc/KsycarbGFJm4oEgKZ8scTNNY5Ronv3Rxqy+3wJM/cDujCqpEkd/PbI8vOJ
         ZiO6oCK+MtKoLT6vTmAF7+nLprpvzOJpoyRs+YY9g4stHKuoN8r+qcewHkebMqZoQWqZ
         MHl2wZYo4JzUFI1uyD6kS5NbBivoN1O1n1kHGgmYEa7Oi5dlsIaGQT8YJG3pQD+6yACf
         do7NFHZf51V4Q8KvJncEzaNfwhNtDni/5smioRKCxHe7Vc+lmEJBGm2zRy8O0zjUXvlp
         8bxA==
X-Gm-Message-State: APuU4Z9Hf8U6ZNRitWN9Tg+0qpjmq1I5sOEaF98a0ooPli5ssqLa9GbK
	830NQ9K7RzN1w4Sd1n5EhMCqk6kyV7CrvgAGKmwr6MMoetlh2sO761QH
X-Gm-Gg: AZFdTZe7xWOff2d7x5pnx6EnJ7ysKA+9UjvL/kQuBdoWZEJ3ggxINsqJP/GKwkQnFp7
	qf3oi1yVXS0NuKMRRjYQsg/UF/N3tEmFpVTFGJjIoBP7GXoM46Y43hMbm/QT+a7PXsFlj64mg97
	cOB4LuFytprwbk2zsIjqJXw8Ao7QOAbnRbKJpdxsqFZ5O7utnZ5wf5R6WtcLFhOF+kDX5o3VwDK
	Nc1ah6quzp8pW+cyfqupd4nt2lkWcMfuLjIdGNGld1amwXCwMx0l+NDzLaPU528R/MbGvKUaxUU
	X44S79OBhmw3TaZIaJ4PDxzTKC8iow0Tkdnln7BTEj92NcG3C26cczBjPKX1Vp7E90saAtFAvO3
	KAOROfbshHvuNVgbLWNFfWRaGcQrs8UqEZYqBH/T8bAzIT28f0ESIsDG1W6KZ2rDGjgOXXUivCL
	+bKY69E4DvWttSSjVQaQLqykLbYcQVzuoAGwHHqPFPIpiZ9OqEA4h7vY2oL49EB7zrQEeeiKNGa
	YinwAYrj6qkrgLB2OoX+z4Hp/ky6qgaWaeG+Wn+v/97AS7biJSjh1gNyyBIlhWhax+ctkX/utUl
	Sa6EGOXGQvtubT0t/9w0pO59/q8Jbw/07u9FeRF78dNZUrPrKL3ZmlyzPLgnXBFWFUhCL6yxFiJ
	Day3zhjMyr3lrSPcUYR2pg4DUJY4CBEXc8EUemSw+CGfVNQ==
X-Received: by 2002:a17:902:e80d:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f1ba1a632amr2914535ad.66.1796346219101;
        Thu, 03 Dec 2026 17:03:39 -0800 (PST)
Received: from localhost.localdomain ([183.96.175.225])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784d7b8sm2211305ad.10.2026.12.03.17.03.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:03:38 -0800 (PST)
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
Subject: Re: [PATCH v33 04/18] ALSA: pcm: notify drivers after linked prepare completes
Date: Fri,  4 Dec 2026 10:03:32 +0900
Message-ID: <179634617856.15491.368694265706846481@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <871p7zyjfb.wl-tiwai@suse.de>
References: <20261113-fix-virtio-snd-recovery-final-v33-0-13a934ad5ece@gmail.com> <20261113-fix-virtio-snd-recovery-final-v33-4-13a934ad5ece@gmail.com> <871p7zyjfb.wl-tiwai@suse.de>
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

I tested virtio-snd without "prepare_complete" on QEMU. At first guess I
thought it needs a direct callback at that time, but I think that not
introducing the callback from your introduction is much more beneficial.

But in some cases, if both streams were already PREPARED when B's
re-prepare failed, userspace could still call START on the group. A
started on the device, B rejected START, and ALSA stopped A and returned
-EPIPE. Is this rollback implementation policy is acceptable? Love to
hear your thoughts.

Thanks,
Joonho
