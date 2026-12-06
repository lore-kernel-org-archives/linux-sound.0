Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562298;
	b=P30UDi1NOkioDbJDbsAuostqXjgvZQtb+L7YrL1R8LR07n9qbsE8quT4ATRal+gMBwDv
	 h68/xmBo4d6gqzT658tjK254C1n+YqtNyCf9whZboJBXFl9Fq1I3AhpnJg2/ld/RimGDo
	 jhxtMIQyXIZGTTsbwi5hxx02OhJKszRHlTuYUHjHJkgm92d1ZY99eZQeZgI78Ju6iJKE5
	 8qfTJig7rc/hvKD2Z0PseTgYBsz5Jwh5GHN1AqIZsaA+MmfejRtPyG/cx7nXFQ+pQ3Nsc
	 KmUd1JMl/+RvftnFvGaYgPJUQOocOrb6B9xOE3hiw34XfNmqHpyj+dOBB/npLaa9+7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=FfC/KfG2TaWo32Y6h5RFSB2MIfgSTKqzQya03Fb8m48rgQy67pIKjOfHw+QIDNLiV1id
	 zfHDIwoQS9JJWq730dOMH3NqOZDQArrCfR0QCdv7CQ0NO46+FO1Yu4wpnW5mpTUuEbWw9
	 LExv5E77Q5sONR7R/vC/jZGcIfh3mKFiIYqsXepSW9YDrkhcc9/oAIKnanLnuC/z4LaCI
	 sKcTmbGeuBJT1aiYmI2ik1s9xxnr/2PXlQqfOSs7vakUt7SjIZ6lRL21hFxZeg/klFOjj
	 eYPjYEdi0Anxchczld5mvEZfqLfn5CQUB6/7eFeO1j7CzoX1u9UBENuNxjl4hoxguQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zk3VWJqM;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C78606A680
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 13:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C78606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zk3VWJqM
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5df1f13so2884680c88.0
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 05:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562298; x=1797167098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=Zk3VWJqMMAldtYeDwpoe4PY0SxsKbFv9jYE2abZzRcVFt8cQ0wOBxemJHnho2SSsLt
         6vXZMABxUSBb2WFJ8ZLLM9MhL7RqYSeTJlqo4pLetiSKjNv62mGnZ3ykFyUn8jECNsbp
         pv3hdtPYedYwKZaAbMWIXfA/YC0JcsRWnYO0YCNn5gLI53X5O8PHC3SU3XkmpAx9dVH+
         dx5aP5R1sZyqxRnVi6fgJvMwG2p47gT9KVZf1Yd0yTBDL5ffSsMItoLXai/1PjjmGtjG
         If9Uc8fBD0lmUcO0utklFYgk9Z9oLqZc+R6I2Q23eCiqpR9hG7Ool+hwdiqk91F8ZVnE
         QBDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562298; x=1797167098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=Mq7k6zezsbiYQf99nRVKZLtqszcZjM2s4Iv1NOjk1YHcaNNAzcbb3DettZAiB1hloz
         LNqFzHeUJMGb6DZxSydrJVxXr8XlONs9nSjmarYsklsdrItQ1WwdEmk3AgTF0MhszWHB
         TyB/E+dW9sG47NT3m/qs0FREo54TnqsX5SOiWw6feQ3PJ5DHsnNLP3ZVSmVw61z9y2jm
         xktW9Gyq699e340S9Fa7v81IB4cUbU7+JqmMrg/ly1eCREBQw98HthB2Fh5axUwoQTKZ
         BKMxu9czDnxesBoHEVuozFonU86vpQASaZRYNZ6y2gv/QFMEa2xewwSsoHyv256tVxk4
         u7RQ==
X-Forwarded-Encrypted: i=1; AL+hErHKHpGnO7OJdC4eorm8oZed5kY17yXQMU+WckLe7Rw1QJso700b8OrmYiMIx8QoJlDWZqYpoen9x18hiA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9WwS/6fAQqObFcn+SpcYW3f2A9EPYDaT8o3/rxFeWPYe74+nKD
	Dm+myYUKU4BxzgdbiDPPRTi3nHYH0VSfSnXMqVzwS+D5j2TAt/nRUwHX
X-Gm-Gg: AZFdTZekVg8ZeNu51v2f901h7hU5/cAoCpD1/TmnyFy12FgB9f99WzQymwW7Xkc644U
	eIvyxgbvxX0/+9U4ovmgZZcotC6gDhOIHV/pIUzlMFGXvg3+oKgpYvvNQQ+UgIvj4PqiN6kKDPC
	2K8WOu7HD5ikofZV8aI9wLMeVfOa7uClLuWQfAkoJA2ceFToz45r1jvpEBK6EVU2FQIozDTWMee
	DT2Liv8fYJb4CR1IET8wdbJQvAsyHPeZdDEquzOpB8vJLtRwBm1hCz1KGiBFjiruZUXkcpB8/TZ
	fKiH5YeNxygRaw8qG/ZoDCWHd+sXc3//1GVKmnazl4EQSmZ2Ifku8yJTyurCk6BtWt1at0jP5VS
	4v0Jp5kjB0axp2GjtSy6x/YVUTA/P3UnlmLH/9x9fjmntBR3GQxh3+Nh8LrtOHfoAW1wdgz7x3w
	HnMss9q5KjR3UWab71rT2dVWn8ITx9B050TCTETsRAuAPJKTgG5GgwIewu8g+SMWy5NtzIKtRoo
	7P2GvtQUCnIuGAJsVVVviyx5BsXI2tH6VDpU1QRAA85jESmFZ99L+y2lh3fq3s+Hed1tQzD9GJn
	36gk2UExA9MN3jVjudc4RQK+M8F0VU7YcFGgc0GhTOO8WA0qWg==
X-Received: by 2002:a05:701a:8453:20b0:1b5:6e71:3f0b with SMTP id a92af1059eb24-1b5d711f13cmr7284337c88.18.1796562297435;
        Sun, 06 Dec 2026 05:04:57 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.80])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm28268508c88.0.2026.12.06.05.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:04:57 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: hda: Use readl() to read PPCTL register
Date: Sun,  6 Dec 2026 13:04:33 +0000
Message-ID: <20261206130433.2597-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87ecbusm9f.wl-tiwai@suse.de>
References: <87ecbusm9f.wl-tiwai@suse.de>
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

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
