Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603116;
	b=1X1xAXurYBBDNN58EGDMX+N7uziVajMojW/dOruoNRMHIK3HdWph21QxOd5SbBiK7Bgh
	 VWDh3Lc5x0f4+qAyGj2t1pOK2UKQPVqHX5oUupt9sAVA4aUXh5QhyuPzhf/cC6TBj7YXT
	 eQmJpCIRmnfHs/mryw1nlKniMzt1OGIJHG3W5Ma3RMoAHhFQSjb/jDeUqqDW6+UP3l3cp
	 R25p2XK4j7hXpUDERCigPbFtCVebMw0LqZk33kbLCeSgHy8K0eDmGlLSzN+66EB+Q4fuT
	 Qvx3qtiwKQhkGpF/w7ZNQ98JI81lSZS42z0/vueB33VV/6pN8mkcvO/jaIeJL9hvuXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xq32HAf9T0wIK7pi8QjEltRKVweUf4Bq7mAMOO5TgrQ=;
	b=mP8vWC19CuPfWTZw4UfvbzU0+6IV1KS+NOsPLdTTZZL6ty+gyiQuKpPnAM6JAfWGRY03
	 AM9tshJRSdBqimgKqGfgDwnvtGQ5gMOS5Br3R5I+XWOB41FJHWjb6uTT5rOjASy6XY5jZ
	 BJiK0xgz1Ap64SD05lLf0a3wpbiqQOc8EGgytigMU6XUYU2MpWWeBVmtUodzSy/y9PGh1
	 euU/SyuV1ehXOa+uV+JdRHp+oW/uNC1nnwsUpxSQ0CT8/m1LUdC+QNztnFdIPdqFjHlPt
	 O8vnXI6k8ExEz9VYOm3rXgnZc/vCyw9vTHQwoIye1/gLK689BsR7deb/D6kPZQYHcWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXLGyLwB;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF53606A321
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 00:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF53606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXLGyLwB
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-949664ee41cso330869785a.3
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 16:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796603115; x=1797207915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xq32HAf9T0wIK7pi8QjEltRKVweUf4Bq7mAMOO5TgrQ=;
        b=wXLGyLwBZeuX/9MoAKEekmJ3r33cPUWYLgzUZ70P3x7yejgRD87kIEa3mNp5SLOJH0
         EUG5CkR+9es/qpOK6HE35SJhaKfhDiRgFNwZApvF3p3saEUNYuLzyezEvbJaMuzX3Xn/
         sb5t8azNWYHbQELIYMViNFhva0LfjaR4rEvvnWyha6MBKdmhP+ChoO+xcj2ua/dmGYr3
         6SLcLmKYSWdMk0qk3I+kYd6DRGa1jVU/8vu1ljb2KnBUTDG7S54wjzkW8V0Ks+X/57u+
         Toany3H7OXuZCGJPsbZI1gbXP84hjUzZf/YFOh26Jwdjtl9qNEAsJ7k1/fr4Y5+5l30Y
         kQKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603115; x=1797207915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xq32HAf9T0wIK7pi8QjEltRKVweUf4Bq7mAMOO5TgrQ=;
        b=Fn8fIQ0UTq7tIps6+hXCItJwxuJKSwRjxQxjeaAQ9WVt9x6jmQe7NE7CLt4O4zEcyT
         Xd0sMvqTWnCOcAaF00G6W4zohizDdLgxaVRYiQyiO3KAdQ+z8cL1nrLsONPx1YxIUqCn
         4z5gIxRARCaiHEb2lEXOD846WyeERkx8WwkyokryCbBcd8cBLLunKyp1rXcw+km0P6Tk
         jqOi0ib4DebyLRlTHHoSZ5AYiQ8tD7YJCY0PS7udipA0Ll6+/lZHnwBYXfMKe/Dhht6s
         ZyQhuLWo0tZkqDfto553qgY4/EjhdmtQrvnUkI34QnTkv5cZ5JI2NLWeJeyKGOCf1QiO
         eiuQ==
X-Forwarded-Encrypted: i=1; AL+hErFcMrLURMcAas769T/REgBPJkTM7rjqqQB5Pm94fjuQ1iHopGadUJtVEyWAH5imck0se2LHvQspEoSFrA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/07IsgW+tzqdo4aZhx/SRxB52sKSFALqXgMtfhPWSGeZ9ynMqD
	k6Dz0OiYYHe6rGAPdC1SsdWsyvOFmpeW6fSARV+tI3uIBjLr77fvRT6v
X-Gm-Gg: AZFdTZf0Fk0IDfE6S3+Y/pZPhjfZjdDhug6MUkHiDsepRh69bhgNiYe4wUb7iOyvXAE
	xyhrnqxFKQIWfswbtvGr+4yWVAvpsxl+ZdRkC9jex6G8p+Zv+KMsD2wJh6X4NxQOgaPuW2Am0ap
	258zPlCyvYpagu+lz77oAjZ1sY3/+F69L3RMbFIMhf2NJihXv+OwovL8hU3UJX4mnLRfvBATgwp
	V1dmpjzE09wKz5q7iJ3mcb1wabqs1L49mmyxwH59h2U5XawZNplWnhft4KcwtFibWQIIOyTz5oU
	BAJvLjbHr+qMepvHClawxnTYAg4jituiK8s0/iLNY37k/Mdib5SkRUPrrbR+5Fr+2uJ9z/M2HZE
	B0A6gyk03bj3j/LXwF+EsTbF/yTBvKany46boTjN1fvrdBXs43KeFy4siIE+S2cffD3xHxsOmwb
	/wRZ6MPXDSihWvuXoyHTqpscCqSIWp0airCiKQaAY6YIu7o66pL5n8xFhxtSsm4eT/9Y42CdWU9
	NcFuMhYvCU5XOlIQPHm743xKPcNWz22oq8BzzGWzw0xMFnRH+jpZLRPRLr0EegQ0FXTwSz8SWEI
	sIWqUHSyGvNRLtSa5ZSQhuwi31c=
X-Received: by 2002:a05:620a:6844:b0:940:ed45:c8ea with SMTP id af79cd13be357-94a82e18340mr1326480585a.70.1796603115548;
        Sun, 06 Dec 2026 16:25:15 -0800 (PST)
Received: from markcachyos ([2601:5c2:8680:112f::ba08])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49daa4sm790438385a.16.2026.12.06.16.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:25:15 -0800 (PST)
From: Ari Avallone <ari.avallone.kernel@gmail.com>
To: luke@phorex.org
Cc: gopi.kanala@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	okerixx@gmail.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	vkoul@kernel.org,
	yung-chuan.liao@linux.intel.com
Subject: Re: [PATCH v3] soundwire: qcom: wait for the link to stop before gating the clock
Date: Sun,  6 Dec 2026 19:25:14 -0500
Message-ID: <20261207002514.31979-1-ari.avallone.kernel@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204195210.3952887-1-luke@phorex.org>
References: <20261204195210.3952887-1-luke@phorex.org>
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

On Fri, 4 Dec 2026 12:52:10 -0700, Luke Macken <luke@phorex.org> wrote:

> Before this change playback was silent in 34 out of 120 tries, each
> after a runtime suspend. With it, playback was never silent and neither
> message appeared.

I am going to test out this patch and return back if it works for my Zenbook A16 (when I can. Might be a bit)

I have also been receiving this dmesg log, along with getting with no audio playback:

>   qcom-soundwire 6c80000.soundwire: qcom_swrm_irq_handler: SWR bus clsh > detected

Thanks,
Ari Avallone
