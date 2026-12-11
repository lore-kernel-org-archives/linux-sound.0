Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985152;
	b=NKQ4J0euWUZlC8qYCntPwI84sNgfK/NT8ypFoOAFmxc51jdGqnnkoVlJqg8zP8EJcDjN
	 +1tXT3YyNiUYNqlB6hC33GDbmz9/OsQRk2j958jA1O/kNNZ98VAnT78z2EOzav3ympG6U
	 LpDNwS4CSYakIkCkni2S4KMRE/k+JpE04atXl6An5QVS9sBvIMXj58guuNtIn0cf/FIxl
	 a/Qhkk8Pxwl0t0jVcth1PiMrwXppk2suGkDaqKSssGznA20qkyqvklO6gTR12UC6meEZW
	 brtNReQlyDoLIzUiGC/JD5xE8+j2o9TTkoNc4knaOfAMF1tTCUr+H8ABkGkeap8nZoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=FRKRjKfn6vEVQRuWb6SbXuzdtTYDVFYqQTTCvd36q0w=;
	b=gG2CJdCo96tVTDELU+DncKvdyzaTavekZEhkbZpZfCeGxe7NpzZ56PgJ2jjmYHq7UggP
	 B+8eEbNwuND+TOdSzWNHDiEITHIxcHaMjsPDYt50nNQ0McqPvtHDguYMTVJSaeQ7BoMph
	 eBHjNayl4Pj0zv8S+2tyEL8tiqpDubPIp5v8R0Q7oljSgWAXDOJodtf7cijX0LX+d9CcF
	 7a0GGcwM/fTN6onvb0N5CRDDmmmO0wfejBsfBcAOK1lCACVmAOJHondYQKHqMvvQ3d5pr
	 AKgRcE8zxQzwWFimb1otGZi2sH4uoZvgLzpa2HAliqfyvWJljBrhhKBCXcAhFZk+wrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=ds4FnnHc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362F6606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 10:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=ds4FnnHc
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d5e645d1so4947537b3.1
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 02:32:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985146; cv=none;
        d=google.com; s=arc-20260327;
        b=BjFl5SuAwY7sYPlveg2u0FlX5MZr9TNHXSGu06s7tOjmoH2UeC1JBE9YdM5Knt/Nai
         iOvhGR1Qnk869i2Uj8MvNgr1cRV6ESSWK/VoUcCLmYUh3sRAxmtZ1yapR/Aiphb1t0Ol
         uXjLtogEbCg8/wtvFxle6XUkvADsirRvlMmonpH79GKMeERr8h4Dloo7rfKFzCrnjlpO
         BV4IyIzA85BTi2xbEYSDX88tq1N/gtWG5W54mVE1jRO1QjbRg/l/xtYGxWxAvBxqtvv3
         ouMKkVkbLqCuBwBipIDWBD287kROhZKJboDY3xrglN+BtCahx/9jmB1W5p7zUb0Ghhj4
         jv3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=FRKRjKfn6vEVQRuWb6SbXuzdtTYDVFYqQTTCvd36q0w=;
        fh=jSTMSLaYITr8Byyg96o3HJ3RLBiU7m+ebVJe97c3FvQ=;
        b=c3fepWhu+yvbW1riXqtA5hEOEtroQrraiD6Dj9N8/5+X/Fe3FJ/MbrHEhtqiVGRAuu
         C4XBvkYp0T8oQZIW69sEdziofEuaSrPJbMyva2rhB4dZDKccg9x9T0hDuowWRngvuaTG
         UL9ZJaMan2288812mCY0ssC+i3fVGhe7Kzf/L4RR6R3A90Wi9H4JZwIs9drsK/nyqTgL
         gEMlwfvNpTBxNbbSvDUL90GD5Kwe/6GQlJ8Icb/Q1qbYBvTvmJ5ES8tj5rw4iRUEWgpe
         WURBM7Yq0SEjYBMHkA+D+9pSwykt3DiqMQz0t3p+60Go6SPM7lK/9h+SGR9ueAekhybS
         X6Hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796985146; x=1797589946; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FRKRjKfn6vEVQRuWb6SbXuzdtTYDVFYqQTTCvd36q0w=;
        b=ds4FnnHc3UML43Y1IAgBSP2h+tE4oNCn6I5MnqoM4kX+oJRh/jec/we6nC9btBlyql
         dG73js1hghypLOsvNzZFVdZchb8PNO8eBONSirg8mYZerMe0Fv+yw/LqJcbJZvqNFiNy
         /bGpveYY7sV/hG9LWt+dszWdVBjBBr1EiAjhg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985146; x=1797589946;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FRKRjKfn6vEVQRuWb6SbXuzdtTYDVFYqQTTCvd36q0w=;
        b=xf++hfGTsvCPGUeeTUrE5yrY1RQRnzIgapwszq7CjHB+hfo9QUc+obj9lCQa4Mfabi
         f3AuxczV5pgaon9nG4bJRGOVmLuQK61B9tbuKjTsr9ETgUZMfhl61vU4PJolwrz3+zTx
         +7s2xm7Tx4zCF/5KhvY0/O4zEElgIX/iOe5RlCRtS/R/ypyFtJgAiOQUZK+pe/CvmWKD
         oierXjdyP6lQjvpSXp1Uj7MBuUA9F9ogqw47vuikhhcPzTMy1Ki92MRJcAw4S4QAdt9M
         hPlbbqiEuJ8xbMVEcDh9gjx2J103OUtdEDzVfXxqY88+ydu0iIUk6NxVB7bJuAUlpzOJ
         oo6g==
X-Forwarded-Encrypted: i=1; AL+hErF8hUZLzI6s3IX0RwNU2YVAYJPoGSiVyxTNuANbx8oBHE7NTnfepH2P23VQLGaQR8T9GmT/22IxYzz9Hg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/FDwAlKtgtWFhjFg5Y0rA/KY7SsQ92cBmar9v30JtDNGsinRbr
	myoSP4rWzushZai0r0idBRYbcR9t2amWPSF1LY5bXKnv29sRkmtPRalevUF16OjrdVlnXGiaY9d
	RnBbp5VgM8mSffnfUH8hS31C+OKGrT4fnVGnBrXICOQ==
X-Gm-Gg: AZFdTZf/Fudd8WG5NfQ6D0v9Al35MtVtZNt+bMJ335kN6VbfTfJzwgy23OrmL+9JGCM
	oLFx9z0lDyc21X5ofOAR4Hn0E74hootJsft6FtvMxSKgxmb/GBCfUSgv1/zPWcM19/rOo2kY0iJ
	gpI83vIQHZMKLx3SsYjq3RiuLys8giWMR1mD5nPEcX8daXtp3tuWuRDZJ5BGGbHr2n6yaA0ITRw
	ycyLcEhg9qZjfFDPH8lvMe/OmtsMyFRoMJpAIb+AshjtsmiLER/mIrqQMhD9FzPWrnOGtwSkm5p
	ybP8AwKK+0DNdPblxSPBo3+N7dSt/HLh0A2k8db6NIrUOq36hAbZmXSxPmBbZLaSKrn3SnxjYHk
	pYatQNV5fXbB6zCHC6MS59sJAYhEYvVEHSmfyInKOaFKETaq8OAefIqVngWh2unt9yWY2biZdr9
	hqpnStbX/echhL29T/eL87du5u1olpeSN9dbs3FEjntFdExR6dazqRiBr5vgfg+RwtnQOR2pPdR
	lYgb1i+3npCJKNRpTapsyamziMEsQUz6z9N
X-Received: by 2002:a05:690c:c50d:b0:8b4:fc2d:2fbd with SMTP id
 00721157ae682-8b75ea7c172mr10854877b3.22.1796985146266; Fri, 11 Dec 2026
 02:32:26 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 10:32:24 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 02:32:10 -0800
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 11 Dec 2026 04:31:53 -0600
In-Reply-To: <dda00dfa-e1c7-4508-82f9-b1ab01876e4a@gmx.com>
References: <20261211-btrfs-alsa-61-v1-0-93d2ccb0b18c@certik.com> <dda00dfa-e1c7-4508-82f9-b1ab01876e4a@gmx.com>
From: Dickson Wu <dickson.wu@certik.com>
Date: Fri, 11 Dec 2026 10:32:24 +0000
X-Gm-Features: Aa3M54ojCtrDFq48h0TBpWWyNdjtq70nZtu9HNq0y1uSR5ec-XZIAybDaDPJr2o
Message-ID: <CAFaZ9eoKggW2inHRE0cBG_RpyXST90Zrzwrj6GswRP6yUoHOoA@mail.gmail.com>
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
To: quwenruo.btrfs@gmx.com
Cc: stable@vger.kernel.org, wqu@suse.com, dsterba@suse.com, 
	linux-btrfs@vger.kernel.org, cassiogabrielcontato@gmail.com, tiwai@suse.de, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026/12/11 20:10, Qu Wenruo wrote:
> Stop mixing two unrelated fixes.
>
> Mixing the two into a series makes no sense.

Agreed, sorry about that. I've resent them as two separate patches:

https://lore.kernel.org/r/20261211-btrfs-meta-61-v2-v2-1-166de6924ea5@certik.com
https://lore.kernel.org/r/20261211-alsa-oss-61-v2-v2-1-3e39e622aa95@certik.com

Please disregard this series. I won't bundle unrelated fixes again.

Thanks,
Dickson
