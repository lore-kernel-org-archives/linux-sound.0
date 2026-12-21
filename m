Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870341;
	b=DruPqkmbYj8FTXKlMykRByl7jxFRbE1Lt4lDujBlRuy0b3Z0c/bLoitS8fs6Z91LcG1t
	 TCnbexAcI76dSASwnTfm7cVSSEElFDPw0lZupFlH2SxVae19hm4fUR6JKJ2akxwM7Jx+O
	 XDAgbnGmfacK4/s40cNRbqpWDQuzg2t948ROsVLbsiVqO6pMhWAxY+Zk1qemox29/PKDd
	 y8PZhJ/L5A6ur2ZKfpQKoKqt8qqt0mDiwslme6TNJqQ0fRQqs0+3loqNW9vuxI9Stva+b
	 fVuYyFrIwIjPg6Oigv9jpxsseG7tNtn4SldcBWC3hJeoKLYnxBDUMQBMGh+lT9KJLYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
	b=jUzuKV35BqCBvQea2krfmsQna0Gy0F/gZry9fv/wGL26V6ZyOTl6cUPh1EhqEVQcuPY0
	 e9uuO7al0A2uZAwP9SWXJtj7fzBrNLmzrTN8V0L0ByzTba2wNECoorBRR7C/NhPzXR/gv
	 7AAd60r/Ny4hvjqHBeSk5LyegZHYJG1tok4GOHkfSCicfwMap3MYXznba5JcXlJu3zU6a
	 BNVmRZmCm+/e4BC9QkzZJcXrg4Gm7Pg+A4l7Mri4gZ//2YY7t7rFyIMWCBEtrdZJGJ367
	 1jhJCrV/MORur3zv7y121ksg8ldVEf4a1l5K94Do6O4VkM/Pp1PZaa5bQIN5ZPgxHKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q2Oh+S/E";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA1C606A333
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 16:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA1C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2Oh+S/E
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5606ff21b94so23066041cf.0
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 08:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870340; x=1798475140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
        b=Q2Oh+S/EESKmqxZC+PWLb6ZDI9HejRqXv9dp96SNijrDrdwCzHMvfkSh1gMTa17Bwr
         Oy1lr0iHea1M3H6KLT8nUOHkY3KxNhQIFIl2knC3qfhmyN5m3lqgrIGJhUXQ+M3VWRVr
         BaMEx2jYT9y12tojFA2nHEqmRddElp0+t/WXAGclRzPVmc90bQhBkAu0h64suwiLIOO1
         /1vows5WOg5qiCu5okTgSIZTvXYBcS/uMTS8JArfWxMNa6y/6CUf7meXCS15I+FKwopI
         UEgARF43IPZyhgX6ZdVvQ0UFXTgssqlFzsY4HGwG1eQ9ov++ya6zlslaacKpt2uJHkf6
         vYvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870340; x=1798475140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
        b=Nf++3P2KF23pjEnkcEZ4EibkBgmx6CpjfdY7O/7Em7H32EIOnZsfKE4O3TAe/rSLuy
         Rp0nxio9iyihAo8E/MeQ+EItt4/msJxMD/N7rIM88I2AEyQTt33fOWy76ClZ8lENeBy1
         imXSxNmY8sAweUgimgu9c+X1tBLKRYQcamS602vcQabqxWwuztZk5HRGPqA3Gr3GCsLn
         PE+/yXGQNZ3UPIrg5QzYivXsuOVwydBihEWvmqodOMnDoweL08ozmPWrwaH4UrwFsmhN
         x5ArJjEkl/zTx8FbEucrW9SlLWm5siHc/96q2FnzvVvkTDOToSL4TsO6P+/gExolCqla
         9nfw==
X-Forwarded-Encrypted: i=1; AL+hErFI64pfRhhGQURzCSfogI7w7dv2oX/OrvqK9LVLKNfpv10OMyabItWRCDfBu1RzfDU6s3gcocY+xnf8UQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uELGxoDtterZpcdoJhrjRjldXB1kJRlDuKfnFtEPhgDV3GXmGV0
	rAqKmtUisJcQpvHJ/43W841hlGJD9o3ozGKVZTY0SHM8KiwZ1OfnzCKh
X-Gm-Gg: AZFdTZdtj9tF1Z3sSfeUdGdnpm8kUUnSiGIbT12R2ij/Yq3wTjyckuPGLbMnepC6kCc
	K/0OVgl9Im779xE/JRx0N9DQ10JhEI0N1CjgwiZBo8UsYfMLZeMbq2dbHfUjZYpUblZm9k4MrF2
	YSp2w3REuaR+37yFT3iPQxZsgfZw0ACgIuG8XMrNqxXSIIfoY6HsQMpCurYHO9aDMrY8PnZ+2RU
	MBHcqT8D+SD8wlS/MP713oWh4zRLceK8lvyt/eSTYhxfHRrilRtCnJ9Qxoiq+4iSrdMLQIWU+kv
	I+fu+R9MU5Jn5WqBcYE4FSZqw5/kNkfbesCqaDizmWphqlZhCMVfdpu+qGAsN+da66l+ZTtjykm
	LR4ImyVuT2kjb+AOb5xA0RXPXo/853KQr15DsflTTTkBPYiS6iovGmg7f1ci9GwbnDsmC40yKIS
	Y07L3klzzc6+MOoBvLSD99tCujBfNeec7qJTxrJuQUm08/iNhERmiIX2NbYKML32oxjOQWZTm1p
	rUBFHU0glnn+W/ep7Vwq5/NgNsRCpW1KxROzIDQrT3hTadrh4hVZNCwDuQb+cpqKnUIYXuowCyB
	jS4Z9WnLm+tuHtx0Qr3M0QenbPY3OEOiakfIjHcFO/WskI+cnuYZm7arott+MrqeyrCO4tQZ1t8
	JuWEBwMm/8AcO4gmDElCkpZIsAmADVg==
X-Received: by 2002:a05:622a:30b:b0:560:2144:8d6c with SMTP id d75a77b69052e-5606c38e36emr122638321cf.9.1797870340443;
        Mon, 21 Dec 2026 08:25:40 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92495da04ecsm15570566d6.26.2026.12.21.08.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:25:40 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH 0/5] slimbus: qcom-ngd-ctrl: Fix teardown and SSR/PDR races
Date: Mon, 21 Dec 2026 16:25:35 +0000
Message-ID: <20261221162536.12969-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012340.24138-1-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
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

Please do not apply this series. I submitted it without sufficient testing.

Sorry for the noise.
