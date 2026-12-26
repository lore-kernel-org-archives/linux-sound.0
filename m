Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290197;
	b=yrr6ihveY2/R/HV4ad2zLodNMbBybZizyJoIpUWR6SCAYqPN8JfrcznF866bHo7DvmQZ
	 hlRu/JFYNLa3CdbVnS26xe3fhO1XTwTE+kEFLq2p/I/BtQ1M3hmoPRATBkVWL1dQwd1Q2
	 v1iArY2mQUpl/tfSiRMmA0sGr3PBtlf4/+US5pQKhWPh1yRg9Qk8VlwHwrUouArqx/ir8
	 r3xX4kxRkg/7IK24ZB7v1f079kTBdodmwevA5/Via7JFfD/KqMnsUWjrW12huAPb8SBpp
	 DTOHDHlKkfl+1E3usql6EBb+vZHjFiv8qkd98eGYgncuWQbWTkPXa6fVABQt1puj8ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RBjNNOwOIWHpXvDCpcLjfg9Jp80PAbcbgxOLjt3CvJw=;
	b=5SvS+BKvMnDF9be7QUKob75GU64pJhrtIiY9fuzKOQnWnqPt5VhJuWjPq0s8qsPk+LJz
	 LFSA3TuYgcoL1zF6p446MEdGmMvcJv8bkHOwLoCAa1tReMZ5mW8Q6M0N9K3sDWPHfPXUG
	 t5KwiF9b+7y4VojC9hcRRzlvl1FNbXl8aNP7wpC4LSE/JEPH8SDDqwz86OAUJEZeccP0+
	 hbuEE+o9Z7otdqBD8z9anX6aPUCCOIScfSpA8XbDz3KhGfkA2IZyDxzW2lymwV/aP6i5/
	 mGnYOpTu/vpNUOAYRVrGYgcKrCfhDnIrtWFDViyNI2jPbgdfkqWPQEnx0DuwS6fF2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6kUPiS5;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635AF606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6kUPiS5
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f1540b4945so667122f8f.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 05:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798290196; x=1798894996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RBjNNOwOIWHpXvDCpcLjfg9Jp80PAbcbgxOLjt3CvJw=;
        b=g6kUPiS5/9qAnKL0n6mBSr6KdwBqcIDa0c0DpW4t0l3iAkZy0UUCU0N/ZGoc7JkN6s
         sJSUHQBlGhLl74ix4rwYnEXYYJCuzjfLJ3GYv01mIZ6rjvKXKbTilwV/Yc5eVlpK1ZEt
         SMH1OiSb/aX0wgSf0MrM07cLiXirRO+/YL9x4yKJur7Wo2hZ+lloRenb4czCNR8BvH+Q
         +MJQONYf8TjtXk8ArpG/Xr1zjqVjnYrk5ePr02uwqfhW5mc5e9EaLryILdGZi9fezDua
         fHxnHONmpHnwzriKoj5738v74WVduSHi/zLNlBoINUGNAJJcjIoo4u/z9ZQgGPVAzL00
         SBkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290196; x=1798894996;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBjNNOwOIWHpXvDCpcLjfg9Jp80PAbcbgxOLjt3CvJw=;
        b=rCJq73Rr65G4/hvn3683fdCKHNFAMbiWkpJuVADO++j6gH8qsz6IBO8gD/g6wyuEqB
         17XmCtEhZ/lq80G/XD75WzDL/GNbboX3ZLrYJgBeTAvOGHpI1SHFfwBR5zXLXKBe2Kcw
         DlzpUIgEZcH8g7llrFlSFAdWDWWbDgC7B/kX11RbtGuOO9V98qH629DrVKHI/ptkFTWZ
         PCc91zP8Ii8oGT3p9yp7tVmevs9qY44KFSRemomAcem+CgoY4xVY0Z0wm8+JqDASnRRy
         bPvNe5JhDKwix0EMKic4gYBnOboPl0dxUV9KpTsia99VVPSVbfAKUK0/ybqXWqjJfYtW
         9yBA==
X-Forwarded-Encrypted: i=1; AL+hErEQl3I2CHY1JGUYGYE0xoPOJZS2lIFub+kscKieLL/KaseJw0Mvw20tYHX4wDbeSWV4sx++UkCwQvkRPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFiXa8nzxtOSyhoJEGDWWQO5vk6DAbCI7yGQsDcYvvv1RXh+o7P
	sPZNqmjj5itZc3KoBizSf3MgWuvws6+8Tvw/8J3XD6U5kBd0ulfKSh2R
X-Gm-Gg: AZFdTZddXRE21wfHboQiU3IfoLYa5ZNMYn5NSyqkQ7TkA1NeNeMYBGjeEiWQFzWidg2
	zwPzC4L2xvOyWqX2pxCpHut90qCZ9BHh9OOg9GW0WfQ70qF5waLV29LT4aRlBxESK2mWS9rG6na
	+m18wAX5/6ouXbmT6gFCZa2hEGVsKFAolKdekYt/YnKBff85sAbTcKETYFDd6p8G7jKe+MalrCI
	QFti1O28UHphHmc4pXsN7nrwOcQmnGeKjTyE/tkpUfIdI8QPwbqHLpQlkAxKlNggm7KXqy8jp5H
	PrCntYa7/BHNtc8GDIpXcvIaEluXJuOtSe497tB8mhIsZ9l/ifp/4luIo4MpYa196bCNT0z3/sV
	BIXR67+R9pk0ET4i70CQdL1EYxeng9zcrCP9/el3s3xbJvF09DYFmNq9fwCU2af1Aa/gonx+MLE
	lV7sKbMt4yF+g/qDN+Pp6u0YpmrLd38pV635DkE4M8UKN4WPdZB0k1mhzNSQW19H7Y6Gal2kMHR
	sYmkFaJqiJjmSla24t85nw5PdzlW2V+IXS0btqTCHJzdsJAsRhuokIteWTRiJHbj4MgbZ0hhEuH
	bWDDVrULBITzrMSgJG922YBuQ/HvjJrTN3dWlY3s4qIn7NzMcnvCsEt99FgpQNNWyGLpoO1c68M
	G5Q==
X-Received: by 2002:a5d:5f51:0:b0:4ef:debc:4046 with SMTP id ffacd0b85a97d-4f00dbfc867mr23621155f8f.15.1798290195697;
        Sat, 26 Dec 2026 05:03:15 -0800 (PST)
Received: from andev-BOM-WXX9 ([88.230.84.42])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm41127715f8f.25.2026.12.26.05.03.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:03:15 -0800 (PST)
From: =?UTF-8?q?Bahad=C4=B1r=20Hamza=20=C3=96zt=C3=BCrk?= <bahadirhamza2@gmail.com>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com,
	Vijendar.Mukunda@amd.com,
	venkataprasad.potturu@amd.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2] ASoC: amd: acp: add DMIC capture switch
Date: Sat, 26 Dec 2026 16:03:10 +0300
Message-ID: <20261226130310.12343-1-bahadirhamza2@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179805710531.962067.13462703594424733905.b4-review@b4>
References: <179805710531.962067.13462703594424733905.b4-review@b4>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 23, 2026 at 08:18:25PM +0000, Mark Brown wrote:

> Should we not ensure that we reset dmic_clearing and dmic_open_pos here,
> otherwise it seems far too easy for them to get out of sync?

Yes. v3 resets them in prepare and on resume.

> This will update all the data in the buffer, not just data from the
> point where the mute happens.  That could be quite a while for a big
> enough buffer.

> It's also rather expensive to memset() the whole buffer on each period,
> targeting only the newly reported region would be cheaper too.

Agreed. v3 only clears the data captured since the last position read, so
audio reported before the mute is kept.

> This registers on everything but only Renoir actually implements the
> mute.

v3 only registers the control on Renoir.

Thanks for the review, I'll send v3 as a new thread.

Bahadır
