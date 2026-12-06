Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796540227;
	b=EcaXVmc9p5BJTxOQX5ohBIbhjlerBYMkM4pD3uMBiSdmpcnuXrDIbMYo40ROa1NMRoRC
	 3xRjK4I/y5rsNeYCk8GgOWS1vS617DkpiAqC0L8ETU2c8mxPjBCCWtTKI+oa0wwS5HAAa
	 3cRYABNtnuk6ka7TbDeXzsm4MOaMKU6gIPDN4xzXg/pNDi1MfcqgJU0XM8MSVsZXQI0jh
	 I9JYm5X2lSu+LL2gxi1FRyB14nU2u3XiqAcyg2M9CMZgmpdiRUXK1bqgAeLUORB6sZ4Rb
	 3d3gXAzKXOzLwdspX2rFJmS+e0qHLonBwq++FUFhdBEsZcG8rKhQmial/TirF+ctPsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796540227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uriocxoopn0LWySC88m2bm54CiyI7n6ae3oPM/x+43w=;
	b=i29Q0f4+arEHl7sCV3lGheUgchtJi/8YXB0htJwuH06IOy/7++VqmAFBMdidS3QFxdSp
	 sbXbACwGjlCArB4wT79Yn+D7Q3XAjBveHj0bzuPpwPEqSTYKVqQoWZvbxYvjWAXTrt/I5
	 dUvPr6IFUQSjhVl0sN5kTvtzsLyZyMg/bzQD9VGhNpQgd+U9EZ4bYubNp7hj0Wr0Fkk/9
	 vA71lH7TCi8JC6s/l1KTHcW77idO51/Jzsnol3JGvp7kPqWWHLlT/9zBOhV4x8NgZw2xj
	 vcR7yV0UoV4x/0fl4rHrwscQ//eyvPyqal9nKHxHqDrSjAX1LMk4DB73Sba2q1T1TEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iX2TAsmR;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E488606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 06:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E488606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iX2TAsmR
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso3795999eec.0
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 22:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796540226; x=1797145026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uriocxoopn0LWySC88m2bm54CiyI7n6ae3oPM/x+43w=;
        b=iX2TAsmRN5xiHvbh9vV0glIMKWzr80chFavbGAouNTeMTJWHSLc8CSlRP3rkkLvefc
         moKXHXuuIPMRhKsoQzYe9BpbIO1DDv5XU1uOZztRFRyOTPLtNXhRvh2LvwWXjXubs8GM
         97NjMcdSBgZ/CEsovXp/85KGN4Sz8WOyKLpjG64aNMNInKtla2CyF3kipI7qp/b0zYyw
         s5xLLPyWJcTRQRvk4fCiTtSMlMHDAuPYLCIa3icqVXHF1YXE5cjPGbE1b7Ltua0HJx5I
         BYlmQ2HncUm3SiKFvrV4syaObooujgiG1azF2SvDwsNC4P0oRXpiRvxrY7kROfbNluVR
         S9Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796540226; x=1797145026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uriocxoopn0LWySC88m2bm54CiyI7n6ae3oPM/x+43w=;
        b=xi82fjt8U6U1ex/FaQs0iGiraMY9YUn81awwBiC/71R1WdqzY4KMvk3g8LUQva33/k
         YiYUFhwzkpFMgDRvnPgwj23ayLFbeyA5hyRlM7pjiF5/GWLK+Z+u3TtYL1TrjAC9N80+
         j7gRKeKQT/JIv5X5dFRU48FZqrx1zgPvPgG2+Bkw9U5b2e1MG0BYnpBkdQ40I2Rb8QNC
         7edyYRtbqoD772NZ8qhSuAfro+KumSK9u+7DMgdDkWXVjlpDtThg+3rolBnRCrVf5c4+
         rcpeVS766OLeqI48pkrQhsOmK7lWyM35aWErVdRtwwjhCXoPPdH1qE9d0RYUWG7mMKuF
         g8MA==
X-Gm-Message-State: AB4q+uHnM0EgjrQII6NMFseqKo0ABjCk5Frt0DjbG8UN8drSOBZiuBoH
	6sLpCDjlOOFFss9mU+2ZZMo7QOmDEX49hMWIGsSDSyY1pKhSJkiXz2Lz
X-Gm-Gg: AZFdTZd/LGQCimhJ7hYyVaDGNYuvdj+OjMeOhGacum09pOmq/aAtMvaiO5/RQYUKLXH
	U6KF2yPmbhZunKSwJgT6BQwRc0eBg6NQ67RiSf/N/DLLctWH28lqCd4DOlEqmhLramdpND0bU9L
	/PzyaBRTaKpCQe18SpguzTixXqzoWcyYxpLNjNzy3wVknK+JgFPIWX7GvMBatn5RNV7lfpuB88Z
	71WKFj93C2Uo9X3EgJ5hLyzVaUyCkRwnC9TcCsxJ/lJpE4uaBPDh319pb1K+LjowLMaiPu54gwW
	XuU4NnHuk2RWt+8kLDnHeDBB2s/kcqKbxGo0TxFjzQ5siyxoTv6nlzaBb3IV5FdvrJtVsWHxP66
	ldoB638kQwX9v67l4wlFjEinuS+MPcjJKPGkrlHPAuzhJJISAng59o+HUC+rdSjgFpV+b5xoyb3
	Ns+gKJlwP/Rhkrx0tY/aZg+btbRLt6VuKlq6qAyXJY9ECUYjbtMqxsEt2PVficgihCXrXM3wP2x
	o+gebETZVsiRYLn07Xp9wuIY7OBW2914huYzWGqWLLe7AAImR9qbLn9G4gE2z/lWnWk3a2cjU00
	dtu3T6ewIf14p9niVeJNXMr0ILEaUHIzmU2GD53BQwCZ6EO9IeNB6w==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr10014557eec.2.1796540226061;
        Sat, 05 Dec 2026 22:57:06 -0800 (PST)
Received: from ico.. (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm24573790eec.17.2026.12.05.22.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:57:04 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH v2 0/2] ALSA: usb-audio: Fix Yamaha ZG02 capture
Date: Sun,  6 Dec 2026 15:56:50 +0900
Message-ID: <20261206065652.51981-1-yamane07ynct@gmail.com>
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

The Yamaha ZG02 prefixes each capture packet with an 8-byte header,
which the driver copies as audio. Patch 2 skips it with pkt_offset_adj.
Patch 1 is new in v2: it makes retire_capture_urb() take pkt_offset_adj
off the byte count, so that a malformed packet cannot make the copy run
past the URB buffer, as pointed out in the review of v1.

v1: https://lore.kernel.org/all/20261204133429.247377-1-yamane07ynct@gmail.com/

Daisuke Yamane (2):
  ALSA: usb-audio: Don't read past the packet with pkt_offset_adj
  ALSA: usb-audio: Skip packet header in Yamaha ZG02 capture stream

 sound/usb/pcm.c    |  3 +++
 sound/usb/quirks.c | 17 +++++++++++++++++
 sound/usb/quirks.h |  1 +
 3 files changed, 21 insertions(+)

-- 
2.43.0

