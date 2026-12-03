Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322734;
	b=nm9j8izc+LLMy7L7LpTVVd3OoSTcvRx1PlUy2fhsMt+LGs2YKltf3hMfyq/CsfQy7x8l
	 zO6m7cL6VVRXisX/EfFNGV6Z8yQYes3sXzq761Ag55AtvEMYPDl2YMf71Kun2GZJwEQW+
	 l6FDdTsKI6giYgWlwDbUg4XQLsFJ6kj7NcnkOT43xx+zTtdbWhZzRh4fT9BusCU70XkL8
	 6tZNJONQanaYk1DQfO6Q40lYPQDz08avJ2/df2uFzXuEvwGwcPzGkFpHpdj8FC8UfKIHr
	 6lA6h/QPBjqXtXCXMAsORmTq21tFJAARRu6TPoPlcoOWs1f8QZpjrmrYZVbA3f+fSLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iDExTd1DU1ZRZ/IsTUBmjaMwV8kc7ISymFR7/sKAa8c=;
	b=SUX4TC60Wk+u12Dq75hIYcYzm7K0aW3WVOrhj1Pr7ULe+i3gDJPHQZ9/hcXOzuK/WbO2
	 cgQ+cEU2YhoKL8j45Dn+t2fj7qwjzOfRvi74RINzLvuR7Q/H/pZp1Q0+PSbWGiSojGBeC
	 T7CBCy0YiXRSATliDTMtixfM2+VJ+FsEr7pwB8fXNAKJc/l2mJMC1mKVbY7KiLAaJZurd
	 4pe2itveA6I+61ItKcpvfxzEFqmvKv/BjDu4MI0dULYcgUiqamx0f6sl31KZoZ6YjxWZC
	 FQz/naGzkpUVgS/UBuWtBf5EzisZRtAuhdgX0B9lUnsFeiXCLAfdF7/Pv9WdDR9Jkbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omQ1eg4g;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD2B606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 18:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD2B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omQ1eg4g
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38747f42472so78125eec.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 10:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322733; x=1796927533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iDExTd1DU1ZRZ/IsTUBmjaMwV8kc7ISymFR7/sKAa8c=;
        b=omQ1eg4gPxTjvn4ZmvDSPDruvEYQQCu6Z9fFU/6lXv4kJ0K0OiL/O+/K4+Gn7N9h53
         XPkObbtDhuhcWWoqkYYuj6A8VvtlIZmCkMocOSfbVwRie+5pZEMaoqniwPE4Jip9E/0C
         uFxw6JIXUVGnui6v6PWayt5fkfvdrAQpS65eGSy3yX5z2sol8jdbYKJrwlqg/yDGz6s0
         Zz7QAWzHtCvtuoefEwJF00cinx7MD2a0Zh+ujAPIeDTfXdV08cvOpmb1NWtqpcv29yOE
         32Dh1Dtm9aOHd+FMKMg2lH02HNSE49VPgDhFWf4UqDTtbeUJOolTzi76NviIJIgGl1sn
         fPlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322733; x=1796927533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iDExTd1DU1ZRZ/IsTUBmjaMwV8kc7ISymFR7/sKAa8c=;
        b=JImQSfyeEQdFb4YNRkoJ8ni4GaillTwEbq051DpZicUfge4pp+HiAPct5Tq9enn4J8
         MyDdPN5LLi9vHTPHfUJufTUFpCACgDNqdzcoyvloVp37EaA/V4LY6RF05yI5RLxuw1oF
         OHv1/D5h8d6BEITpZfhOk+upE1pQB5DJDQcMIt4L3k3KGhhzDYhzFbJ8qV1gIIFVs50C
         +2jpZl0RYdsVyg1X5NHlG+7MobgCAUDl3r9/K8VVT/pCI4jcxCWiPCX6MWUPUSI9wCNF
         uxN1DbvTTNY39zKN1ZVr2x9jSUQryKCV08d9nOo8FDigja9ggN4RMYXU7nFNkrCYV5tO
         /aiQ==
X-Forwarded-Encrypted: i=1; AL+hErFfADiU+OAIfbdWHmECl4qfzus2DEpbZ0EQh9JyjTQOW9h3NlhY1CFwwrfR/I9WyZpinx2aw/lHwbpPVg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9XCy7KtF6pQd5U2KJVh7/8kymehQ10HRNx7HOay5SsSPg+MiSG
	kUg51zr4s6ZATgnQBZOTuz52aTq3h7KBitg4rlTiYK+rPsmgIlHAK6aC
X-Gm-Gg: AZFdTZcdlY6C3i/XAub2RaoiDVhFHv7nxBiIBOuWdVkdeSjBoQK8oZcV7iwr7Qzsdef
	rN0sS4a13SImDiE+2jXlemDoEDitwDY0CDjm5ZHuobOTCphnXvj567mENbUJQj8VyZKB97Tx3Pw
	ecFbc8u8sYsigmlo9gtdTEDBXALPheMQvJT8JMIfUOQ4xOKZHtW8xRcs+4kikkh6bKfKpAjtsw+
	OeqPD3XmJRLKnRDyuNvGoztYDC0ptvSgaMz0Qab+QLjQM9fqrGHejr6kuFKgje73/PlRLw3g6Jj
	fOAAGHvPuHsnExqYFETcih8cgjrP+bNkDbH39Vy1ZqfmyacIMOpPeFXzQzgPumyOzIpJ4rpuitt
	CuTEbXQg0+hQCBaFx/A+qaxYwwV9MEkj+hyWgfenB5CB/ftZGdiLqS1lqfbj/EsdmLy58I/G8IU
	RscxyLo5Bo63MvK31hW7aMoc6/KuMj8kFVCV/PGq6YOp5X0cJMFsSYoNYM8YAKUKRToQJZnfiP9
	RKjs5e7UT+P/LY1zZxgWWCyth2DrjQqWJBlVuMF5RFuBb4Df8/w93Sb/dIkENla195D2d+8V6Ms
	TfRWAv4C7q9hxcv5s6VW7/Dyy5mRe/kHSfuwdbfQLAM7cEGi3ss+
X-Received: by 2002:a05:7300:d086:b0:387:4455:b38b with SMTP id 5a478bee46e88-3874455b988mr2458365eec.24.1796322732787;
        Thu, 03 Dec 2026 10:32:12 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm161879116eec.10.2026.12.03.10.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:32:12 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: broonie@kernel.org,
	lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH 0/3] ALSA: hda: Separate codec read status from response
Date: Thu,  3 Dec 2026 18:31:49 +0000
Message-ID: <20261203183149.5620-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87zeumtgjw.wl-tiwai@suse.de>
References: <87zeumtgjw.wl-tiwai@suse.de>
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

I reviewed your comments and the issues found by Sashiko AI. The review pointed 
out that "0xffffffff" cannot be a valid command with the current command encoding. 
It also found some missed callers and error-handling issues in my changes.

After reviewing these points, I think the proposed API change is not needed. 
I'll drop this patchset instead of sending a new version.

Sorry for the noise, and thanks for your time.

Best regards,
Sreeraj
