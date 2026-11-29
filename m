Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953592;
	b=caSAogYNCfW6S+nCnKKpKnhSpdEpudYb5mZp390TBrubrkdS91kyGTGcEMW+UwvOXF9u
	 9T6U23sg9j5E9M/G3w9viOxmEb6r4lA5crh/rn3n0reLYBWsMvukIRcpkvls8kQPtB0my
	 uzIik2SqiCjNbDDiNXgxHh/PDOTVDM7GutbwtGpr0GggQ5YV67Isw4Shgk47DP0V/fHsi
	 NA/VZfRmv6I7wWaARjI3l4wt+7qZ8ym6FIT2opgU3lSgjqAlqodUdZupi4CBeNnX2h4Vq
	 +rdYdND0COtE/+2fS4dFPJOgKgpFMDof29/RxWFYJ+Q/G8Kw/RfKN2gUgzT3XddXe2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
	b=B46iqK8++oZQpHoEk8SmRluqCHJNXF4L9nUx8PUREVXZ+pXVKVy4h/Uy4FDXv3rcNo+9
	 OC5UPpHkuQdFFmrIoILcz66CvXSHhZHpsZXIj4RP8DOfQWLeqQE4o/KUEzh9GZ5LH+pAn
	 Gsr2Mpyn1YFxDtjFKGeP/0iW1zTDYzuyE3OCzspCWpYHEpgr0mYHxUb8Zi2JVzTS544ya
	 nxgRbr3t9UgfeKyJxfOjSaVjDMF1Zic4JwF5HUCxJXo8qoV/ICllR8W/lAWs2yij85D68
	 8y03vc0m+XEhouhP1LgBqlg3adDXHdsrSpK/TeHrf2l7E5bw2W6Vto+W+h4l0Iy+szA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i61B73Em;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486E2606A33A
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 11:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 486E2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i61B73Em
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c10dc41270so9892100e87.2
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 03:59:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795953590; cv=none;
        d=google.com; s=arc-20260327;
        b=m8daiNJ5/lg6t8OH8vF0kQXK6Zt9gAgXjSPm/IQU6/IXFg+5rOZtLm+KTZbMjk/pAk
         dtHa1dqyNm7OPOPPDZgoDQ8kKrOADfHhcMlAB4+uQyVRB76r5BwAybdgFNd4mmjXUDbr
         U+ee2LmJNDRCZ62Ja6KBaHsFIzuujQThXebPp+fusR2PGO6FfnjoMYl7Jp25V5b3ZnZL
         9sRwyST17KCYDyKPznhWQ6+sNqwdyBOKVUwt+/ZZJrWtecgdLCsDO7PRcpNw95UybqCH
         qfgsW7ojh2+0G3Y8wVWYolWVAMYRGzR0Sda6uJWSgeevXPMuSRjyJ0Rie3aMCp8yyiVD
         8qVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
        fh=PC4wtDaVTfPjwF0axiKq/4cNE9wEUDGIRIP7ARKm+jQ=;
        b=NQtnbrZQGs3iNnEc7yDrSdrbmO3jSm+hDwKIPiKXwNg6uwFgJx7rN1eb4WuuFUMt7q
         9WtIfYzLSAf2viFxLyEfw9WWScVdl/R6tS15nG0/3Kc5lzCYVJSBw+o2V6FVwV2qcYbl
         DsPqLnO0My7MS7bvO0XJRQ3YY5/wEeEgaipgL1YB7JZW5k1IZ+uXpfFvHB+s6/QiHNua
         GmCL/+72sIzTKmK4RoXM2wP97FHlR+NPdTuJwibHkCKWFebuZlTbJxQEVGxl76TZxbUZ
         k6BQ8VOqhBEjUOwcqrbrxQZJ0zC3FvHx3gZVBoz7HmYyG/8LWViguUC4nKngigxx5soC
         4UtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953590; x=1796558390; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
        b=i61B73EmDWizOJCAOhjV7lqx9LUQP/wADV6ozCaad2Sw0TJ+yJCRWnY9W/ywmn2m50
         py04A1M186B3/nf1XZS0pFHaN1Sso5tT27RNaL1wMyLCd4J+rfykH+nd10x+BxfNbjGt
         JpFE7Yi66nLF5jrM5NdtAoxSpGYEYXmP5zGqgbXGNGQAijUcIaWEzhfZmQLVmMAtoLz6
         ByM67awiuWc84hFQo/xXW0+1iayK09dSilG1rX1IsfAm58bO9i1LQm/s7d8DCJjZ2bKS
         xUycaMvOSfOeT7TdvaJILX/U7ASsTv+hFRV1qLH5o0jeNwy+XGaNAhMfbehzK+0rT1dG
         pNfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953590; x=1796558390;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
        b=TWH3iFBnAu36DmM83wdJQjvcy5AnlvaUsQBVTah8QtQhyn8fYSiqVegSV9uk67vG7d
         Q1POsZiB296fkNpP6SdBlbvyvCMhLiDDjJjJUNORccPtfuaMCazD3xUz00XO/3d5b9Cq
         hAyUn+GvwZTvVENYwp1WRG4v9MeatZH5AErPwVyfTh7DeOEWh50T/r/PNwIuCBt3302p
         u0yfu39uog5bM+33yRovcpQ5uZ0Isz1nnyccAkHvFjF1FRXVhsFNIxEUS22Cz923R/QD
         VknjCFpilzKwV4fppdTLjl1fswA2gHLJCJ/Vs3O88wDkIAuLkRERjCI9v6Wgq95KTj6m
         BxHA==
X-Forwarded-Encrypted: i=1; AL+hErEQJyDKVNi5g10Rb9qQjhXL0AOmYhmsjaJmMoAva/tXGJ9PtaTgezU7O0bWvZkbAdYQ0m2rYY8MaKaFnA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9NPBQlXs+JgvM8RJh6kLs/goZrZFhnxSDdePQcHTYf4/I23uwn
	XNMoi+ak6xJIEAvcSlrLSc2wDB1fuvPQXN8KO7R4hQRXeuud2e3DmJkBfM64+FJDDQCr5hgPil+
	H2AobmC1Fciiqz9e2UKd39T29+wajcNo=
X-Gm-Gg: AZFdTZewQuIrx7j/A6Q/XFWiCDZ+XTZEfJ0zbOMj3kCGrRT2kwGG46EcEU7cge748v2
	B7wbJ+MF3kYht4GATD2FRSOS0NlcR11mxw+8lRdtcRatFx3J746qsnvXC8yuCkbwBNsq9oXOWQd
	fFBd+n0kJf2vihiORDg5k9TFRB2H9JhgvXGs+uBlB7z0Pf/4a6+QbC7pAFHc2x9GlaH7C3YFGEP
	ylQmL5oDoxIWW/t4R/w+H+pthkLtkJZIyAKDSyakraUj25LvvvHsN5SGA6WVq2ZDtQQ5zL5vNfo
	h0BmBOMl8tAxyZuhmjN5HlFHsuDUXvJmEEakvVh/g22YToUa41hX4TR0l6VrKFUMPg1DTZKMAyC
	Ak0GAhx06ZVLlkd6N+6hcm2ipCqOepASLp0c=
X-Received: by 2002:a05:6512:400c:b0:5c3:3a8b:9e8 with SMTP id
 2adb3069b0e04-5c33a8b0b9dmr2673718e87.63.1795953590261; Sun, 29 Nov 2026
 03:59:50 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-regmap-kunit-val-bits-v2-0-81db3b79cd3f@gmail.com>
 <20261125-regmap-kunit-val-bits-v2-2-81db3b79cd3f@gmail.com>
 <awbk6Ah554O_Nxg5@ashevche-desk.local> <awbncgC-qNTtr_ID@ashevche-desk.local>
In-Reply-To: <awbncgC-qNTtr_ID@ashevche-desk.local>
From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Date: Sun, 29 Nov 2026 11:59:38 +0000
X-Gm-Features: Aa3M54pJNmGL7GNHYqoU5uZCBv49Zyhh3_DEdTI7G-WK454LKrd__T2-LMUzvRY
Message-ID: <CAJsKa+5dvApyOapLg0BU2mBiyoOpNUcK1kSJift4ofiu0j+Mew@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regmap: mask values to val_bits on write
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mark Brown <broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
	Neo Chang <YLCHANG2@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 at 13:49, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > no? In other words, do we have cases IRL when val_bits > 32?
>
> But this question stays for this check
>
>             config->val_bits < BITS_PER_TYPE(map->format.val_mask)

No, I could not find any. Values are passed as unsigned int, the core
formatters and regmap-mmio only support up to 32 bits, and regmap-sdw-mbq
rejects anything wider. GENMASK(31, 0) is also fine, so the check is not
needed and only val_bits == 0 has to be handled:

if (config->val_bits)
    map->format.val_mask = GENMASK(config->val_bits - 1, 0);
else
    map->format.val_mask = UINT_MAX;

I will change it in v3.

Best regards,
Raffaele
