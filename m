Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282128;
	b=1QbMoJpkN1/4z+vqvYFU1e2KpYHRKJd07dx2jJK9X5jlvQKJGHawimI5I0dD+mofZaAl
	 WgvawwosuIlFQmaJhuq3PkqzO1uotlId4p0CsZHO1b6XfT6kTmj0OAHiKOMzb0TLziufn
	 CD9tv++bsHYjjki5FNVwSG265/7+IsMtcmf6AlIf+97jH8R4aT7qXjaK3c20JNU9u1Qt5
	 CNo9Ib7vmbZ1mx4afsb1ASOc3c4MRpkQ4NVELN8JTB7LiVJ23jGyC0qhHnaV00WuUVUcT
	 xSMHLYtXah4eYYAvQQXOcCdWS+iVtmeygUkCxExNL4VtA70QCYI/YGS7TJ/6jG6mssQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=l2whHV41YjJrCI0nLs6ETHFjCMF83O6fMBof9j5PLCI=;
	b=csQC+k92v9hQHnCuSLYsSY85uIneq5fXLRJB0IUd3oTIo1n43TluH4i+R7k3kp5N0MmB
	 2GReYvpaU76ehwomMRsY2qclulz1u9lThK6ddT7bwqWL7WQMBOoI9S1H4w/5WqX/L20ZF
	 X0VnaVzBvy2lMuZ3yjtVdJSrLhe+krX50Q2xu4U+Ln7OY47At6ly1e+lGaEG6CXI4XAAh
	 nvkHoQFz3Wi23xIl5Ok7cfV7KV3oFrVRrXsZQN7XGvt9T4ArZabkh0xxDzrFYL001nO0Z
	 71bprfmyKjK4+9yj/foB2caZqaSFbLFB5V13dpYZEgiJ20S4uNv9lvUAtJuOtwjS6hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIe2YZ4P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EFD606A681
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 07:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33EFD606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIe2YZ4P
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdece95eca4so2984141a12.1
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 23:15:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282127; cv=none;
        d=google.com; s=arc-20260327;
        b=IX5AiJUTOeHuaiPvu5rL4dcBhzdGygHpBTq6gZtsOETtOKKG3hvnHt2QgFAtf664H0
         seNTqky3levcjYC80YTyslQ9lsbCmNhC8MZ+zlfuTJi7cRMzt/fqlUPWwW+zMnVVA3mL
         f05eNm9PTPQ3T0/f5HsPsUY1wigp7zcq/fI1nd5O4LVE5DHFpZHlHRBx4xWU7jUX8WVv
         /P2oSaiQ/O/i4kR8oiEjniVoHr0D2HZ85WBVlJhIQg5Kktj7+MzC+nud9QVbCIExjtEM
         tt3UEEzcx3iBnIfP0l1NYdMNx1VPIMjmHvayo5EAwi7w6kvlet1no+O+KPBf543HeNT5
         qIAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=l2whHV41YjJrCI0nLs6ETHFjCMF83O6fMBof9j5PLCI=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=K3AgwlZIFIFZOa7yjJ2rj0CSu0wJHm/R6Zprb3WdjbFvWwJqr7mTnXMj2E5nmpVJ4Z
         Wh6LFbLVgMMEYGU8a4UMExe2FqrNQ3kzZKjoEBy0p4h8lZvV5F1eCeN4x/YDn81ixlKI
         kvVapJvjVZQ8giEEZs2hI6O+uISF8+/80gnOWmFT4HxzJnwscL1m/ZbG1XFqQodGVV3w
         H+mYzRV1bnuGg9P/W9w9LqDT3eu1gDkiSRULzZC6iiKauztiFXnEpNJeEkCU9jOVGQxv
         QZvrxWSiEHKP9rv6/4yNou2i0xHE9GpQhVbD4P/wEqA7txOuEH8NR7y2f4vGRNS1bSyG
         ZdwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282127; x=1796886927; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2whHV41YjJrCI0nLs6ETHFjCMF83O6fMBof9j5PLCI=;
        b=jIe2YZ4Pz/zuUkP+Lqlu4tRE0NeIkSS9qI0aV8AkxmZ6N67IVq/Zl6/cXHzSlGjQZR
         cNE8Bs5xbIFfiAt/y9DWmpqnBK3rv+7wgqh/8Gx/I3Vl9tTttkf1rJ+hVgpVREb0cYUS
         VlhLak2Si8czAtUBlGCTGMGfnS8ifLQSd9zX1ArQbD7SuW+Y6w9I9K9Nr/Mj2K5bQewR
         FQiUrw2LMmY9T77bgWvtX0Unu19s9n4FW1Prc8lqX/xlavM9RUUHwK0vYdxjQTE9C5UO
         T34R6KR3gLQOQD4ucDbHBY4Q9LtiXVtfU/HGXVGFrkVyg+rHbW1tRLp8OunvZTEUk5XQ
         7ZEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282127; x=1796886927;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l2whHV41YjJrCI0nLs6ETHFjCMF83O6fMBof9j5PLCI=;
        b=otJ9MIlxSxzPrVJmHQK65t7TQ52HTKDPK5WK5HOOeBFYncUlmkJkQV9CPNi+2FrZny
         Hy2f3ZIVEgvcBxUNWWcjU0BmNvzByz8vCSQhylY+2VC98861vwnBIcKYWEbnmao/TdAn
         Xe0BmMIa7iNfdEDZ4qu8FCIjiqc+LRk1eq3epxy3wXFb6GySUNy7RuYFYW9goF5BxLKW
         Ho2npu3uFN/h52rzyQ0kNI+Qlpo50XQmAx49J/Jzl5qr3weS2d6sQKQN6AMlJPaajT8P
         3jrDqkt/WFfqV4ZpjhALjisqZf8oCyhFgkTUxDapgE7XHIv2vPD+URn1DA17I6M4pg2s
         4/eA==
X-Gm-Message-State: APuU4Z8R+VHeW09WYfetclxjx8qpOAbJprFukiz/npdTEXAiIBLqu2Ys
	OL8Ufw2uBZCx2gWT+7aj/F0WXLhSrJZTBoKZu6W9nX6naZvD3X/l95au2AcKg+EtMGF/+FtykXD
	lxzx/4wKGV8EDWhCO2etpjgo+edOKKUo=
X-Gm-Gg: AZFdTZfw6cXMS+9z0z2T5NvekWNzZqBXHt63qAAajLP8HW4/uNLcF6juBju2ewyk9xc
	jx6Adu7KIrC5HTatgj5+u9cWGwIy0QfKzShE3ZiW+QKnjiigBGk9C0Iwu4cLb5/4OqjfD51bjGb
	0w++QMb+048xtZTtHHm2BQiXMzQ+N6+eHNYovjCKGHmQ+a4Go4q0Df5kiUOFbLdXQChLJr15Xd9
	dI3+rdFi6SJyjJazRdAVlYJNtRwgv3zg0TLtmlnUyY8/934cBrZRl6xGm9UxFN43eIk7o03+/tW
	CBX9NdMrqoYAyIWUUIghD9QDwlO7DlxNqto0bqdgYhKykphlrziXnj74XGWBJ3S/FE51DN5jHY6
	xx9t/ayLudTfNiFl6r2uoYBRrsM+10JLoCTLrs4+XJLk5BIoH1xkhLmoSuSWzbDv9rG7M3ZcROk
	XFdqtN24+E4pz536/FeQ1x/j0phQgFpSbE9wNy48Mce5k0LPH5
X-Received: by 2002:a17:90b:2792:b0:3ac:4e18:238c with SMTP id
 98e67ed59e1d1-3b41cb0c476mr38090277a91.49.1796282127111; Wed, 02 Dec 2026
 23:15:27 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203063435.13517-1-phucduc.bui@gmail.com> <20261203063435.13517-3-phucduc.bui@gmail.com>
 <sashiko-outbox-247250@kernel.org>
In-Reply-To: <sashiko-outbox-247250@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Thu, 3 Dec 2026 14:15:15 +0700
X-Gm-Features: Aa3M54pqMI1yb-jBSmnI8aR4yxzpEuDN9b6KARijvKTOj5yBDrivvBoe-wE8fUw
Message-ID: <CAABR9nGrkggpBGn+3tFbHdQaHv8hMv4JPa-xNJD1t2pR9+4bxQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: bcm2835-i2s: Check clock enable return value
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> [Severity: Low]
> This fixes a clock-imbalance bug introduced by commit 517e7a1537ae
> ("ASoC: bcm2835: move to use the clock framework").  Should this
> include:
>
>   Fixes: 517e7a1537ae ("ASoC: bcm2835: move to use the clock framework")
>

I don't consider this a major issue, so I don't think a Fixes tag is strictly
necessary. However, since I'm preparing v2 anyway, I'll add it.

>
> Both callers (bcm2835_i2s_hw_params() and bcm2835_i2s_prepare()) already
> return int, so bcm2835_i2s_clear_fifos() could return int and propagate
> the error.
>

Good point. I'll change bcm2835_i2s_clear_fifos() to return int and propagate
the error to its callers.
