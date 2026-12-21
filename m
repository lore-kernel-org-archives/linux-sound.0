Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815852;
	b=xvtaGMJTo1B88rtCAoYW0aQ81ss3vUYtkpHHaBpABMEBbr6J3HjyM93sg4wvgd+kh+3q
	 dVSZotHPLFTBj9m3JwwoZ+v/zsUwtcgPhRWFSrsGjGBsAjKOzld3iRWJmMtol7vgSSlaf
	 3YdS6kkrRJUHUCgdABtJOeEnggsJtGesgCANQZSduTlQTeuXUR7N9MBeaj75I1/7tjIhn
	 cZJezItxSIG8f5AUJu81u4MCvUfiUZdZRYoJgpRXstwPovty3XS2we6+k1cKx4U+aXrqO
	 NnkXdUDMnlhu/23lWxZPOZiexocjk0gU+NXSaUPUsz++ByD+uFLoHek3LONO+uM9JBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=q1VXYJaA0yi+3qENh2J1T0Q0Mt8Ysuqmd1zz1QtZBks=;
	b=vsOaoRajA8P1xyVLatAjI8+4jKXQUV0wlHuPoHVAo1EH1zFTWPrmX34mCI7mX7gUBeM4
	 bMFCTnGDD8WsI3pbJJXTMuENKbDh+zBnN2BY2nq2RDrt9R7/TiEbcACmaR5bPl7Q9s8e5
	 tz0yADdFTLKTYpyrQ37uq4N28E1UPohaYQGdrIbaqYjGJhbfXRj7tGx/S3/W/+NvPvvp1
	 WDmIM3BXdmPLD++hD/dR5NGCvpVviU4KTREBN2SABP/P4N6WG/c5I3xh2uNVF1gdgB80V
	 00kk6A0fzVAI7fTITWNvxyJSYqdl5KY2Vr43NMta0fqvPn7QH44DFzcDcXb42V98toA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ubjHpODM;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA00E606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA00E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ubjHpODM
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56070770cafso7793091cf.2
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 17:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797815851; x=1798420651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1VXYJaA0yi+3qENh2J1T0Q0Mt8Ysuqmd1zz1QtZBks=;
        b=ubjHpODMx2mGHdwkLfvwAKxEudxIe7WM07K2RPm65rJNr9wo1uQpAp3s4S//vzGNQQ
         DCYVONC0dmc84dTWeTcHGxtrJcFrimxZ5ArakRHIW3eTkRHKNw4xgP5v50ApT3mIUDUB
         loHTltX75fwlMn4ReVOtTTpUxhXyhBAKMw9bbidvCjYwwhYTdFbRKz4aEhKfP0ZGhTbD
         y5JzVicg5yXpgYQ8kiavzV50Hv2fCM6JhOi14D8lUoZN9Eby+gR+MB3jLXjhgN2/TBme
         ervY96K0MaX4F4CoeZ6wcadkiqduNNFgYNXyQJsTsrc77+Lw39NteDooUF+s9GMb6/5n
         sknQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815851; x=1798420651;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1VXYJaA0yi+3qENh2J1T0Q0Mt8Ysuqmd1zz1QtZBks=;
        b=xfgGlxTIlhEh+jUn0iRb9nX0L2l9sylfQHiLeov3bJkmsWyMaaUTd6UIWSLj45CXM7
         THDJzsOkOAIW83y1XMUmSycKS7/qAonhoGPuz/xW1DgWk3n/EpCBJHuCMv19YawvV16K
         S8CJYGpNh8OvtLklo3XfWAOVDq5zlzbvWsV3PokL60P9v07+d2dv3SvyL2DnnUrn0Seh
         yhLnGumHLHqFyAzcJD9CLBZnCYWief35/PY0KeNI1QgaFPd68MqarmtYOBzUsgmSVv1q
         mCH98vqz8oNGmgnbMXo2Cx4LY8uL6ZIcxN3Y8IBYz43eC/RiLlPxokfxGcia9OiK5KHg
         L9Ug==
X-Gm-Message-State: AB4q+uHZtL738KdQKLY/wVHOX7IvlMdJpvbgcNyjPP6zLRdt2A+ut3Gu
	UpLxoRh59AUQoz5DlNkrxShjzRmOCZcbMlU7Bw0pIjjNSWUA6oTWPeEg
X-Gm-Gg: AZFdTZdXw8tugLzli8WZySd+MrqsF1kfafBbo53mX1WIn7gAcDWCBN8+oUe4Ttf2G34
	EmBJVLF6nFmDjAmxIsEEwVFh9JYY71ON4ML83PMorTta0ZJBDNlnuzoMSnIPBRsZ5gOmWNnBbaC
	ouPxCN+rHopUXvqy+nk57oxp5m7M6jHXFAk4BmtGmyiXJhGsKf8Hrmo/eGM726y8pYfCoGzRzSB
	FgQPalhV+/bnK3wcmFRBKf7PubBT/084+PJ40sWlejEPWvyoqYQRk1UsUOJ2Q71JplDi+kZa7we
	0/vf3XU+vX4eD/Ii6QSIcr4egNhdFZ/wdxmwJnkcdZaOAJj8Lzm56ECfJKtg5XVhThZ+kUOOWgm
	nzeNhoE+sycnbPYMnuDTYOtWuPQARTjiqxhFHnjMhUd1dHpcMW0baY6YLEZoyHWOn7tjYAvIelc
	A/GQqpNonMEdzHE60E83U1yuSVl/gUP13I9WycWJMdyZzLeYOvRbL3T7MOaltpiuS98pshmgLqp
	50E49SoI0dwSmYGoi9Dnl0gzBNpMxqMy/8S5D9TpDgz0FcpNgWQL91uSmFpXydKkO2UQ7/9T5es
	1HZsQNVhN78veHbSYgang54HmJ9vBSThtBchcQ3i+rFBhwCaCcGtJBumvj6AZ9y6VtscaIe69qR
	zpEAFU8r98MbfTRILxJm8QwFCV+C7lQ==
X-Received: by 2002:a05:622a:14cd:b0:560:6aae:bb7 with SMTP id d75a77b69052e-5606aae0d8amr90731351cf.15.1797815850442;
        Sun, 20 Dec 2026 17:17:30 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm36347591cf.22.2026.12.20.17.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:17:30 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 0/3] ALSA: hda: Fix races on beep, connection list and card_list
Date: Mon, 21 Dec 2026 01:17:14 +0000
Message-ID: <20261221011723.18120-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Three independent fixes:
- enabled and playing of hda_beep share a bitfield word and are written
  without a common lock.
- The codec connection-list cache is filled and read without locking.
- hda-intel frees the codecs before taking the chip off card_list,
  which power_save parameter writes walk.

Patch 1 is separate from commit 2cd913d5fc78 ("ALSA: hda: beep: Cancel
beep work at disconnect when beep is disabled") in for-next.

Found by static analysis and checked against the source. All patches
are compile-tested only.

  ALSA: hda: Move beep enabled and playing out of the bitfield
  ALSA: hda: Protect the codec connection-list cache with a mutex
  ALSA: hda/intel: Remove the chip from card_list before freeing the card
