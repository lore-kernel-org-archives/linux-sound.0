Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798628557;
	b=tY/wL5cjrI7aiutNmb3KfEa9sXyyoeci8MEcCh8FjDMB16XrbNF/l/iTWnRPcBu3oXrd
	 Jtf9MTASC1VF1l9OxsaM4tD8vxexkidEpTSo3PwB17bIlgPnhG5HKOtvL62egvSYBw9Cq
	 qtfxZ6uCdbQOk38cMY1gxNQ1Imw74Wn3xkXPRzy98eV7W0JOUJPbs/cDn+CLRnbnLSKw8
	 VZKyKE/mO2m2MAwcVSlyiguT3A2+NUfrwaBYpYMnr+8fB5r5s5PNxx+IuLi8vH5snuvXX
	 U8I0BdsoovLvj24Vjzw+WBE758gDKwsdHwv4n5rhNqJkh6KoMYLWxrhLJr+KJPBCoLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ipq5ZJ78wx+PXvgwt8V/5Cn0sQ2qwPzupoZde/DLuQ4=;
	b=oduJXw3PACNy7Y+KCPZi6AhXmY1vwP73T8W3yR6i5AijvtcKYUILe2H8a/iIArI74YLY
	 paOJulR36GBCdQE0RquHs6ueuB4ry2o1xNK7SVgCly75rNrwZqa20ugA4QW8nRbhr4/P6
	 d0OxGW8f8n4p8KdrINU4uTr6fRtD1qpPjKZ5nOkk76eJ8fgP+QkEBrLfk97eIlxe4Rdf6
	 9h4H/8RwSi8DmztN7h7GiE8Zzaa1pbUY+7FzzEfnhiiP7+mBeQuT3xV02GKzI8K5jU4r/
	 td7n+NkQkurxAyj+B/riCuhApwUpfXqMiklX7VPllDV/aTuID+8P/S7cZ3pmOZpwb4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UboXDazc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90079606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 11:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90079606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UboXDazc
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f23caebb97so4683879b3a.3
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 03:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798628557; cv=none;
        d=google.com; s=arc-20260327;
        b=jrN7S74qlCSVCEtXWzVJnignAZEXJr7W4IhPgmvEI/en5BQf0UgPXTDSlLSuE7XDxm
         P+25qm13vqRJvJwU4El9XI3E2VyjY/0cP/3yYybZsOiHQgAF3gvh18Kw326LMeo4vTdr
         TArHJeMil5Tkg8KtUtk6DzoMNXFkT8QMsnl8gP6JeZgO5VVLjAf4iN/S0wH1Ki09CX43
         KgVyJdfVIrQe24VivbvuQ8cvKVTA5xWWIMhI6qOZMuGsI78B3wjpFBDe6h30A6c50uRK
         wCXlnUSEv9gV/+2EWvQONtlLaFAAePhDEuTEtnYBVKjwkwdcTUcnnH+++ilhYGPHtDb3
         zO8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ipq5ZJ78wx+PXvgwt8V/5Cn0sQ2qwPzupoZde/DLuQ4=;
        fh=a16yFWlQETYj78jSpLhkCCdenwxVcRhB7SjnSI1AAJU=;
        b=Qj+ctkVESE87vmA5DhnN6bWa6p9Kh2XC2AQPhPPFEjx9hL9URMwQBLQGHfGwvEf2YA
         Bs7Rf4uVV6pVEobdYRIDZwFurKqF1oB9NL3/CSxgQYJ3VQcjYn/g8MJIHni5yROVPlSD
         YS8M7AjdNCETeicO21zXPk3ufwj4Fr0u0yuJS/xihAJY5jEGhRaep7Ai7ZF6mpWvFLt6
         R01sw5nsH/7j0lsuohu9VcbF66nKF3r0te4ry+VHYvtbJ1MzYQ1eHLRe4j8XKnf+eRjC
         QR/KoaZnN42BNrH0k0QeC+2gr21MXNx5HYLBQuil5016YLC5F7h5QBOe6GzDxLwkfTj0
         WUXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798628557; x=1799233357; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ipq5ZJ78wx+PXvgwt8V/5Cn0sQ2qwPzupoZde/DLuQ4=;
        b=UboXDazcQxnJKh3JbMWKLdKNJf93g/sEfi+zUKVtdcNtyS/jIkOK39O4SBdHe+mX/m
         bziufLvk6lV/mMJJ1dTJgjeMcUjYvdanFK5XufYNsXQl1CkAhmiv+9jnlZCafiKKNmrv
         3qHH9jumB1BNn6cHS/zVPxfmNRGu4k4rAwG9yOFj1L7wCKDedFC5QVkL9GaC1WA2i3D/
         N80fB0WvJxxV90tC/OhTVYmwj/7XGtSxRx8uS8rewS6zLKGYrDpKLfi+YWFvF5DJyuh7
         +Iu5h8ToxB3jE7dTXS9nLXsur4Dj/0g1MPs6Fvyjo1Z9ztuGB3AKnhsYJhJiFnne6kc7
         d2mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798628557; x=1799233357;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ipq5ZJ78wx+PXvgwt8V/5Cn0sQ2qwPzupoZde/DLuQ4=;
        b=T9+lFi0/yjaJGPw4sX6KPp4S4983HwSkzgU7QS2quZ0HWevW82aooJSEXIyFI+FVgv
         2Tr57qEVqdfRRY0OTQD3cThvt52Qq2K4u2a7jWR04K3v04gwT1X1pgy6lyFD80u398WH
         MejJ8DXakHf3Jw6uystACIELAT9zPftgTJz5aG0+zxj87504E0WB+4Q/Tv6UYfUQPp6T
         tJANK4uqj1j2w5A1z/yjK+35K2UEEw5MgvvBN9IslojPbSUOCYpML1esAc4zqWgXL///
         bv5la+Op9AyZFBcCyykYIJmydXrAX160xr7UTrqFyNwilX9jUIrquL5d7gNgWhNAJ3O/
         4rKw==
X-Forwarded-Encrypted: i=1; AL+hErHao5ifXCCmx3fRdjrH4SOCZe0MXfj9qJlFzNhukR98pdoEkfOjtxY/JwgqTm2/hjtjHLIRIX67IogOoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFm/rWejreKO9CgUB3NnPSR07xzpIYGnaISAhzqykdnYFjLotvx
	Z/F82/LxOeHPzTgZlVRSGC6Qf+YHQ/yOnKVS2Q7CoCzxWuSoXtGo33+39NMqlqrwMFEhmcrhyAW
	pWoCtkhxLP2hAqJTUwr3Edl7kmOP7v70=
X-Gm-Gg: AZFdTZcYFU9VlbyvB8BdSVbclmWcowY/uRGs45vf+24H2N4/32o9h/R0m9OPB/TGxYw
	C6azA684wx0YCsDIaa+FoAzuTyK15pguKu7uQAb1fkZtUHU5AYA1RBjDAM4HzDQ/jRdpNWn78pK
	HnHXsxuwGRDxLJBYYV/YLcWApcJ4nDQ2qbhcP4OnZHj0HQ6omgQkLWYFzZv1aUkp6bzxcFkJ2ac
	akFI5up2fYXrO7JHbyzB4h9j4Rqev58ZJMTBWeBqEEgO5pdbIoZ9vd2kzqLZ1fP6C9OtTVeaLyU
	l4l2KkBaogE6azFWc5P+3GvwiW2XzCh1tn8UyPCJ52od+KUgT1s8fiJdmMMGyZBMAtyfXZ0cfFi
	S99kopiitGgcChmq2dwtTyyLdNLKaQTyMmkUuJd6J86UXTWa6+bMzkWUv3XCLlDD6KLVwtTfVcO
	G42OLK3r9jdPVAPBI/lqbXVtONalORhpj1Xyn8a9fek0LGTd4RlzOwSYi65Dg6mN6KCZjOgg==
X-Received: by 2002:a05:6a00:c810:b0:8f2:e863:899e with SMTP id
 d2e1a72fcca58-8f2e8638c7emr1959090b3a.12.1798628556934; Wed, 30 Dec 2026
 03:02:36 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
 <20261230095312.164558-2-phucduc.bui@gmail.com> <sashiko-outbox-292665@kernel.org>
In-Reply-To: <sashiko-outbox-292665@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 30 Dec 2026 18:02:24 +0700
X-Gm-Features: Aa3M54phU9pv_xX9yFcyZaC5XgXysFylEXyr4ekIm-XYpNeEL8YXtrVSpJt2ASw
Message-ID: <CAABR9nFKXv9-Xb_6d1O0OVFmjBdk-VPsebt485+1oyLGJt=gQw@mail.gmail.com>
Subject: Re: [PATCH 1/2] arm64: dts: rockchip: Remove fixed MCLK frequency
 from Sige5
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Commit "ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode" later
> in this series fixes es8328_set_sysclk(), so ordering it before this DTS
> patch would preserve bisectability and avoid merging or backporting this
> change without the codec fix.
>

Thanks for catching this! I'll reorder the patches in v2 to apply the
es8328 codec fix before this DTS change to preserve bisectability.
