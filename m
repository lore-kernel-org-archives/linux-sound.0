Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212799;
	b=TiKBYuhKu8lQLJkCYeSzG5l9kJEX1E7i6bWe7Mf0Ur2b3UGKvRCPYehARLlwKdJKb0E/
	 /opbblZTIpxLcCQFM5+Q6xXURjvJvkcfkxB75ZdI5EgrzQXBYJ7+AxJj/wz60F7eyDJoG
	 yAm7UC/KPU+1+MtRwtHwEf1HIeWZe5GDYtiWWNhGiUAV5oLxxMsC4PsqPcdLYUkPpaD7U
	 6rASyKab2PHLGUFq0sxsG/cQWvLfG/bfex0G5LZEJkEaNzhTFgk/Qgxm8fVHKqCNO0+sj
	 2fG3B2FfqxF3y9kIBHL6SZpLYrKqaDyaCvuQsYRcjDp+esIKaIHEb0C8GdfzyrsYUtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6k5YBHJEWY9hmZKicd53qMwjrCSQnNXbbKzZgYg81ms=;
	b=aFI9fMx82RKCz1v1fSP55t7mOSmWcSw2e7YEOjMg6r+TtSIvAOil+V2AdjyzJxsh88aD
	 /PvyiR9KquFYFg3EdKyqEApcl/1YJjMID/nezoUs981PCnzoPbCG4mGpOL5en4lUGuaG8
	 lGjziEq0PxV1aqGHqwPYgbxp6VKSJ21PAbqfe9pi/FPLWeB1+hEhmL2YChkbeFspG3pI7
	 FU3AZwN7cN6+0BLJieY6GB3TeQM6rur98vqCCHXQdHQ9SdapMBbkQ8kt5JGRoB2scl7Lm
	 TRnaJo8hJ5ySbl2b5r5V/ErC172EgF74gwfoqAbqnS/vKo/5W+PhrzrQTtZidyFSFIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEKBoz34;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B015606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 11:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B015606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEKBoz34
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385c497bf94so1807542eec.1
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 03:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212798; x=1796817598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6k5YBHJEWY9hmZKicd53qMwjrCSQnNXbbKzZgYg81ms=;
        b=IEKBoz34v0VP5tApuGgnYsXIz6l036Osc9C7W/9506V3ZUzgZUhD5gdViZNUPrVpKR
         yTFJzO9UpteIkmJMjPv8sNRB/u2kfQxETPQhQ6AA0zJKKUEBwFtAse/ibli2sCyU+x/U
         4sJSu9xDq/qdJmSs3eKzT5fxos65SoRjWz9Vb98P5VLKZShO61WbOxyeMDFbfxX5t10J
         0sI9QDieGED/fvpthECjt7mqQr0l4ckASiG9/dzxeSlfehqnev36VPwuHQAAJG7wBdwV
         t5hiusVZwZQVvTim4nlE0Nyrfs7W1Ell+SGNBPQP52zFH0hLKIYUAxWxHUCSUx9pAi/C
         7Kwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212798; x=1796817598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6k5YBHJEWY9hmZKicd53qMwjrCSQnNXbbKzZgYg81ms=;
        b=PnPfl5f9UQZ8cBuYIQdWaMkM3+oP2X8h76JmehdMiZEOS1M+FerJPgod69nHF+2i4t
         jVzoZZg3ufvxJAGE25/90a62Sv2HPUeOfjD/fxJV+peeQjNVXfoELhi+Nnz2PLch48bn
         sAyQZ3Z8NW68fumdZ7Lmf8U5EAoc3eo18/5IkDFNhsl9DdpBwRlWUr4M9du3b6hmvr3S
         OfAjs59W9tCNPAJzbUglqcjHk7gpYkzKJ+mVAmdmqFuhY37tILYx3Qa799YawZfNr9Td
         lKqnZb3RHmnvN3IPQlz/yqbDZiVryAiwjGS82W2Ai+DiKFGbSJZk8v1rjo2JerTmR9No
         WP3A==
X-Forwarded-Encrypted: i=1; AL+hErGBPXGqbY/L7PpF69VkGCmPWKy8UqnEk5YmNnt5k51/QIDl/6dDjJcvulglZiOA2Vrkj1XVg+ljB5wicQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8efGfj4zjEdIdrdGxd/jH/Dazi4tItDAU8pY4a1k64Ax4O+yKq
	N2XXJzskRPMhboVRtex6Y6iab1FRz3WHNEuE4A50L4Xqh1Fuy4soeTUO
X-Gm-Gg: AZFdTZfvW0glDVP9gIKFYyghNp8Acm3skcbVw6URXhSgLHY+hxtgWer5Yc62DKOds2A
	BRTKWa6TpNGolyCJEymWyAMdVPFPS8I+v5zKM6bjllN68r+z8xgFLUItDTjfxvoT3L3GTRXIpIW
	QmPcP1VUvpTf9knk/qCC6VTIVGOErBKMT1AbL/j1cJZk6NnmN7ZAps/KuFHvUuY7lC3qMxaX/rI
	liy2y+jevynN9kQRXOd4pnyeemiwhEDz1t2vKpOJSaFeiaJ8Kz2QTNKlp/1+/v5L7Cpv9x1C9fi
	Dvz2AmMOV6MrU080jknFuJcsNQWtElD/8Db0hNjMWwSpmzeQX0cFk5PvJnGx/9xXyQDdTzclYMC
	T624eGWasRUrQB9RbY6OOHlKOWslBhROtFDYXtd2/1Vh08iydQaLC2zCfFyzEKjIxVtdJsD8Op1
	b+Ja3vm0+8VujxA8S+1lrRlcdLHKl/aiY9KSfD4+kUWysgON6x8Jz03PPjZZL/a27IImUAIWTbG
	pE4twb6AC2rpAgNIT55zujnl8j+lJ02CY9Jeb47HZ8NbQKbkoUmfMp1Bx8k3Y44awILLE9oxoGg
	a2NkBRzTf7ZLOOhUUYvBTnwCSBMQVA4xISR6gJTtDVX0iFIL34p/IApSVSCXOmWWxzuCTbIPKA=
	=
X-Received: by 2002:a05:7301:f02:b0:384:ce59:5e21 with SMTP id 5a478bee46e88-3856f6503d8mr37149250eec.32.1796212798217;
        Wed, 02 Dec 2026 03:59:58 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm149837317eec.11.2026.12.02.03.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:59:57 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de,
	sashiko-bot@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v3] ALSA: hda: cix-ipbloq: Fix runtime PM handling on probe failure
Date: Wed,  2 Dec 2026 11:58:52 +0000
Message-ID: <20261202115852.2662-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202103518.4945-1-sreekuttan2156239@gmail.com>
References: <20261202103518.4945-1-sreekuttan2156239@gmail.com>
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

Thanks, Sashiko, for the detailed reviews and feedback. 
I also appreciate everyone following this patch discussion.

Honestly, I've decided to raise the white flag on this particular 
patch for now. The runtime PM and device cleanup interactions 
turned out to be more complicated than I expected, and I don't want 
to risk introducing further issues.

Sorry for the extra review traffic, and thanks again for your patience 
and guidance. I've learned a lot from this review process!

Best regards,
Sreeraj
