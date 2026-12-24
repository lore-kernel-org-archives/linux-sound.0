Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798080821;
	b=QrlV4IakyCv30uMNtCEj+Eh5DtL7A/o8UrOW1sx6T8OQnx53D0Y2nI0Tv+VEeIylt0fR
	 qCFjoiZpvpYxrfM073n+jINrXR2yCTBp7/2YURuxdaa5B8Yw86HGMlL90jg+8XuTQYurX
	 RwljF5jcOUgtDousqRzNg0LtZjpdnFiAWvU0hW6Lpo14pJ4fawtiTKcjeEJH4xmIQYaR0
	 vooU2UaAr2aAJ5SQo7Yt1ABvqw/6gSgEjJN938CdMihsDl/JuG8dRbKdBr21ABapVQa53
	 3H52BEkVqBlun+Dm/KGiDgncM3NgHL8AIAFjNjxs7ldpLVUB8w5Yij2VCGC0WjZu2xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
	b=i7X6glRX2WoaSQN7L9x2wS5BWfx9+pQ3SPRDTehnr4LFL5iKOLaqGRclGoedcJ3/Bwee
	 5NRHNYSFhNZtkOoD5CqnGHpv/jr0wXd3Vq8WqghhstxkVVcBEec3Wtm/bWNff62rRjdX4
	 IPc3MnVgjJVD15v4VZLrZbllZsX7fusVuGj74e9jjsAIx5nQE4UIrwBL/pHeDD8c+ycuq
	 IqiHv11CFtNkoQrPYdyI0TFF59qM8V1KOQ2hFXUSS4rYJVBV8627LZaM7a+BICFN8rBjb
	 eL8UjwLy1G0l0iCEgnOVGCdw6p4+ixX9rFCZY5ysW3C6q8kp023/PaLCLiTdAJQyDcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dS+tsk4s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EFE606A334
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0EFE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dS+tsk4s
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9a3adc7b548so335254241.1
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 18:53:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798080820; cv=none;
        d=google.com; s=arc-20260327;
        b=OvIppD+DU2N3L9zfg38BibfIYQu/bmjmz8aNnoHaL+S9OGH0Tu89S+2O/2jeWrps9Y
         xWSqvyaWmWb5niBudUSuP7a0yDYmdo9jT8UEf1j6YTKMLWYsjrQa9oD0TXtEJ3UEdw87
         QXfzLBZY1Uke265S2+/weyujA8yV4lABX3fpkOq1UYUcoZNAFM48zZDMC60wnr6SSjDe
         MAuwCaRVRY9pX8tINfae+AyU/2JhMgSuKTBrXI3mRiAhhf7VcIhUc2Ryf6qzAqyMkLe3
         hr4rX5jvB0auaBI5GwPmEJZfkO71mRwXqv3vBrMydkXkRaeC01kHde02mKNKi6vcj1xe
         zH0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
        fh=F5QjXKWhEuY7mx6xGNXSJD6IT5g3p6CVVpPZskrmy7I=;
        b=RMbtHv8OQoqnQo4XiCHx3lYik89qXrSj/yfYuaMHcYp0ojfAdGTIQ0kd9WAclno9jJ
         cqt7Dkpx+Ssxu9sUCSZHgffItGpf7cujR6KyXdmaOMni1ClIW00E16AAPNeV+N6gDb4j
         JCw1GjYT8c+wKX01Hwl3YLWGISlwbiKDjzX4QNQ6JdTzBLCpT2Hini0lDozQ/sVmkzVV
         UTk/iXFxtA7cCZlBExqDfD/m9f/mlH4rjtPXMw3Q/ZwD/M8Fh6loKS1gN7VqxkokB4NW
         MDWbBBavzafsf0YHXfcMBhO+9R/C9MkXKdkkeiGc/WM9p8VaBeq/y/xZK7uaze9JEErq
         7+Hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798080819; x=1798685619; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
        b=dS+tsk4syV2+q0OTcYyREwvuq8MaA2kcw8ubEP/42dBRwtHKOcg7fpV9xERgNTcJea
         kcFQs6wTPsd5q1tMN3PvKDDeAnhj/uyAJCoh8y4Es87NYE+j9eYe/u2nNWZKrVG5KTum
         WgpYn7cYc5yC2VKqzCg6w9DpvwT7O+59cgeJMlsZp9e3v64rSZPv15NCMqQ2dgaTtV7a
         gQ22AfKfC4y+2lCxxI6iw+yrCA9GUiw+BdIIDPt/wjpH04i4gnCSC6yr/UqFMNHeSL8g
         4sDyBXn9Wx6eKd+HJSv1YcsNdRJeVzvI6+i2jmhqFpJ8Z4rJc2WhO2mF8TTpBa8JCkFP
         dEwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080819; x=1798685619;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
        b=jU1GL2lDNDxW8PxFUd9cctHuu1JmgFk4I4BHb5PpUPTqoIDbqJqLZ46h5TCSF+/7jy
         G1TNLbVYrBF0QTXybZ1CFNIsvtoD49Hky3niWUcJLfAB4eMdp5vloTy4vA8GEvWSJIrc
         BMtGbY+KwOXmM3kJh0aFQgk2IotD8KMxO99z5OX+jpWh2mmAvS8zoxYHjzvboJCvxuxi
         6ge78vVrgLHHBo+DwrFA7GEh9PP573JNRWw4BpNh2q4HTAsMzR+opNNuBcckITgvaHey
         s47Uqn6IQUPmZEQYMgM1Os2q0E+H41aiR+Eck5RZOzNCjkB4LgjnOOhjYW2+yGTrgFCC
         wntQ==
X-Forwarded-Encrypted: i=1; AL+hErF8ih7PBJaX6GcdtZRde3gWVPsfVjd1axzpGq5mJnP2lkIjZroq5gBCgldLkQqtUpT0ssgFWxLtkQWwOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYY3dHY2pPKNc20FqUT8T3qbtKJc+7KczF7l7SL1lydX1KyGwI
	G/la9r1K1anqPcFjUpo5cnmLTsS8bYbCvoREW9rfrlWHxAqZx1AYeDSbQbWO/7k03BzH7V5kSLg
	y8CPq/tQvxGYS7r6jjQ3FrNzfcgaVYh8=
X-Gm-Gg: AZFdTZd75ZpF1Kd9b95reenSHt8WEQ+V4ew0tpgOKclsEX1xLB7UGQkFwQJ2OUOMLxq
	63UfHL+YVnA61zooIWsFeJ54Rc95QjnxNr9Dewvgzm/vXjO8uughc14QtTwfWZgTeDbW2eLTkeV
	1a4NcASCIs7vsqY5pojNR3/LEO/9gXhO9Xz+oGkeONxLerTcaAF5KiV7AXGjXCCsIvnNOERqguH
	tBbF+8iIWeEd0k1PXC2ZzPQpGzNw64KB55sulAOiCF4WKwZzw7AxJmBMyGx2k1Zu70PN3ab9k0l
	A9ckijgFhC6WEqwqDFdDLbgMJ9E2aBvzh0O4FJwbvJwohrnWn+jSSbXbLsF+Q+EEkY5e2LH/2Jd
	qWQ6pxd8kMsEM9t8xe0z4pLhbipPvxEH7K30OmiPvC2plViz3SDPsLV0KKH79TAqSzByCSibChQ
	rMDAJblA6rbxsvB0mzwT0K6IMBGe/l/+i06T2dg9hT
X-Received: by 2002:a05:6102:e0d:b0:7db:320c:8f2e with SMTP id
 ada2fe7eead31-7ddc004128bmr2783449137.23.1798080819661; Wed, 23 Dec 2026
 18:53:39 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bbb aaa <sfsarfe@gmail.com>
Date: Thu, 24 Dec 2026 02:53:28 +0000
X-Gm-Features: Aa3M54qtdU7LBDzoIxomkctfLZJMWVjklDhxoZw4zDc1hlrIecUisj9lnAFSGTk
Message-ID: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com>
Subject: [REGRESSION] ASoC: qcom: q6asm-dai: playback stalls on MSM8974 after 222d04cf55bc
To: srini@kernel.org, broonie@kernel.org, linux-sound@vger.kernel.org
Cc: tvlad744@gmail.com, srinivas.kandagatla@oss.qualcomm.com, 
	linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I'm working on a linux port for the Samsung Galaxy S5 (G900F klte).
After updating the kernel from 7.3.3 to 7.3.11, I noticed a playback
regression in QDSP6.

The speaker initially produces a brief burst of audio and then becomes
silent, although the userspace PCM stream remains active. In some
tests the earpiece also stops working. The kernel repeatedly reports:
```
q6asm-dai fe200000.remoteproc:smd-edge:apr:service@7:dais: Error
queuing playback buffer -11
```

Starting from a kernel with all three PCM ring handling changes
reverted, separate q6asm and q6asm-dai modules were built with AI
assistance to reintroduce each change independently. I tested each
configuration on the device:
- New hardware pointer calculation only: playback stalls.
- Reset queue_ptr on prepare only: both outputs work.
- Reset dsp_buf and hw_ptr on map only: both outputs work
- Both reset changes together, with the old pointer calculation: both
outputs work.

The regression therefore appears to be triggered by commit
222d04cf55bc (ASoC: qcom: q6asm-dai: wrap the position of a full ring
to 0). Reverting only the pointer calculation restores playback while
retaining the two reset fixes.

This device uses a downstream MSM8974 machine driver and WCD9320 codec
driver. The QDSP6 source is otherwise unchanged from upstream. I
haven't been able to establish whether this also affects other Q6ASM
devices, so I'm reporting the behavior rather than proposing a generic
revert.

Does this occur on other hardware? I'd be happy to collect additional
traces or provide my kernel source.
Thanks.

(note: the kernel debugging, builds, etc was carried out with AI
assistance. Playback tests were carried out by me on the device)
