Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698857;
	b=O7LAAEiYr2zUl3ZunxB4iQf+Ubsiwc3gPOwY1WfVhbVh5LNuPkdayoarbVeC6slhHU0q
	 qwNylUXSf0ooLBAclVHOvndXxt8lImSFTxKLdrEn5OtJ5cv6v1pl6a9pfuXQK30HB+ab6
	 edtzIYTz0KV9Lar8h68945VtWgFcFFhuE84mmnPrXhR6za5yEioqbv8yxQams3A1eEq6R
	 Tz+gl1D5zSo8rxjLKHqRIl/98X3urX255BdITqJokQaxYiVd4e/UK/6suuUcIcAzOQRue
	 uji+B19GxAIrZXKvfLJ/sWhmX2VsHiVdmvM34pEIvLg4WMFQkwDrvZZv0JjKHiuhTHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OjWVYf3ssgtMJd7J1leSa3tZAmJ9LiS6TF3mCQJaAoo=;
	b=VCUbyduIcutgpGgFOh7m5lD82evOzRx9RL8ISfBL9Gk8normDxBKSSux3z8IFd5hbn9L
	 5BMd4HLfPUYiUDRRuju3mB3XPj1gVBXEVLkuAQxgWpdA+C15PDXpvsCpEWGsZANLiDp4r
	 Sx/Npg3WWbto64zc9anUUuNZzU7SOZGMJY2pAfo5M3/8iH/MrZadHM+KxSudF9A4Nifms
	 RhdXuqZYkAC7W+9Z1OaV75PD40XaFLBtbwc9GJ7JdzbyHY4gZnEVlgxG/AqLbALrMBxBD
	 CgcH2y3SsYDf1Oh8CIqL07zNbPzILV1letcHBVo6yXDcW84elILX2OMfAqN5d75gAow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa0UwdrN;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF963606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 03:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF963606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa0UwdrN
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86103aaac12so281387a34.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 19:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698856; x=1797303656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OjWVYf3ssgtMJd7J1leSa3tZAmJ9LiS6TF3mCQJaAoo=;
        b=aa0UwdrNvF/HYWfa64C/oSZZh7/IY4T1XnNy6xAOBt76ZHtiquSgxNAJbhWJpcFlH/
         VxQzPcaT/pn5jA8qSgGlMYv+fjYVUPZ9pQePOGUgkMBKwmlw3XAir0Mysxx8ayLVbatH
         bg7u/YUWD+Wy7KUHG2gQAui+OnK5SLvnP7dQO+1011JpgkMQZZiShJZ5FztoFtf2fbFW
         yKFfBU1FdIBVUJtSj/6f2EdTtgrF2oU3Gd30RPGq7sz3wNVe7KiFjSwfkQeZLST7N7AS
         N2cSnexoJ1rTGFqj+CeXZvHkGWmPtnCU2iniIFcqgUM5PyonSb79jvGRUihY7B2+nBcF
         LdhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698856; x=1797303656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OjWVYf3ssgtMJd7J1leSa3tZAmJ9LiS6TF3mCQJaAoo=;
        b=DKn0hSpWB/gbFXuvACyHb+KvFZb6BJL5/m+WLwQKnJZnEoF6jcQEVmI7aA/CKhmesL
         1LK30WmeskAiARgiaBUZsCAnhH8LMxSF99tEAdnDLQK3OsertdDIsri3nTr0pw9uQrPo
         2liPSzPoghB4dTZqxcujQdB//gJhz7CjcVTODQ45udWTkJ565O+AR0hDpsgB8m7+R5XJ
         ESU/3VHXwR/vU3SHflkaGh8RqvMJl8JUlvw1AHcsMHfUhDPNrFz2PNxAlXXYVtPYPJvW
         rAKCThW9gNYOfhoNeFs9uDE9O5F9mUCwdMWMp2BIlVtxFpPBgCYzrN2jvf5DVmwQoDoS
         DDcg==
X-Forwarded-Encrypted: i=1; AL+hErEHZ71IyWq5M0cCAP1BmVuiNz9B3cbsPsqE13up95r4Bh6OYpbi73VQb07MaNTdiNpQWbUzQDfO9ySy8g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9AIt1i7snSstuEh7QIUw4eND4QSsuBpBOTpNzqdzMd2ZLim8TT
	7EhYopOrGWMY8yrGJLMn9rz6p8gubpLEZIb2tZG+Ucc7ja8+Q/97+PIU
X-Gm-Gg: AZFdTZdBSkJi9IUrTvbOKkG9+EKywwwHmuq3fbLRaxvwM5bWPubPhk8a6ma1QVLmGzi
	l6s4EaOlWfx62us5GLd3+11gbS+Ivi3e+27slEZBqViJK1FiRtlKcjxcJjuPeOHOcnrY2vjLVix
	3wzztgT/soJ5UicT+qtHfEC1RQiJdEZ1eL3GpfzKDWm1D/RSQUF/WSOOlWQFshkIxaBoPFM8EyW
	s4bIRsVngtYWP+cRt1zug5CZGCByn2dQZsReSzPYx46eFDR+Vg6htXocILCQSRkTo0eN5rnfhOQ
	7z/BcrsCwE5mNy3wDPfmd3JsaMF9z7/RFPTOJ5JMUmqP4WK/xheTRdz3NH1YU34QVvk9bPw92eS
	CayejZ+H6J6BDrJcuToa9Zw3mpSRNVwOHBHE+W7gYgiAPAanJHaGi5Fq+wnOk+7QQVWta0ppUi6
	rQetg9/tPGaDy9S8cMTDVA4/SSJdYT07sQDpVC4JPC69CbBeBZa5LJx4UKxlHAtcihqPNm3NmNc
	zOIaikB96K2+r9bLG7sZ9Net/wt0J5OAn64AaloZ14IwV/TowRuauWqpSylUGYqxj2rnKB5I/jZ
	Htx87CUL3vabyZPMKR4rxE9jgEjex54R0ZIaZwRHLTu7NWQ=
X-Received: by 2002:a05:6830:6410:b0:862:a575:22c1 with SMTP id 46e09a7af769-8642a2c6e7cmr1262260a34.22.1796698855561;
        Mon, 07 Dec 2026 19:00:55 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm12362054a34.18.2026.12.07.19.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:00:55 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Christian Ruppert <arc@gmx.li>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: Re: [PATCH v3 00/21] ALSA: usb-audio: Audient driver and iD14 MkI support
Date: Mon,  7 Dec 2026 21:00:42 -0600
Message-ID: <20261208030042.3750404-1-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axb_SuI8Sxm0g1QY@khmer.arcnet>
References: <axb_SuI8Sxm0g1QY@khmer.arcnet>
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

Hi Christian,

Thanks for the answers, and for testing the series on the EVO4.

On Mon, Dec 07, 2026, Christian Ruppert wrote:
> Not sure which one that is but my preference for this kind of things is
> generally the most generic implementation with as few special cases as
> possible, even if it means some additional reading/writing after resume.

Sorry, I was not clear. The simpler version cleared the mixer cache
and sent FU 12 again, nothing else. I kept it small because the
device's own driver on other systems writes nothing at resume; there,
an application writes the saved state each time it starts. On Linux,
the usual udev rules run alsactl restore only when a card is added.
When a resume keeps the card, nothing writes the state back, so I
agree that the driver should.

So v4 patch 22 now does what restore_mixer_value() does for the
generic controls: on resume, it sends every cached value again,
readable or write-only. It has no flag or special case per control.
On the EVO4 it writes each cached mixer channel. On the iD14 MkI it
writes up to 13 write-only channels and up to 56 mixer channels. Like
restore_mixer_value(), it also runs on a runtime resume.

Each write can wait for the USB timeout, so after the first failed
write in a resume, our resume callbacks send nothing more. Each channel it
does not write loses its cached value: the next get reads the device,
or returns the init value for a write-only channel.

The callback takes a mutex of its own, and our get and put take the
same mutex in place of mixer->lock. The reason: a generic put holds
mixer->lock while it resumes the device, and the resume calls our
callback in the same thread.

I tested it on the iD14 MkI across a system suspend that kept the
card. The callback sent all 69 values in about 23 ms, with no error,
and no value changed. With a test-only build that fails the fifth
resume write, the callback sent four writes and then nothing more, the
next gets on the mixer read the device, and the next resume wrote
only the cached channels. I could not test a runtime resume, or a resume
after the device lost power.

> IMHO, we can also submit this as a follow-up, no need to include it in the
> current series if it's a separate patch anyway and the bug it fixes is
> rather cosmetical.

I'd like to keep it in v4, if that's OK with you. Patch 21 drops the
restore that the generic FU 12 control did on resume, and patch 22
gives it back, so the series never loses it. Could you test v4 across
a suspend on the EVO4? Your Tested-by is for v3, so I will not put it
on patch 22 until you have.

> The fix would be to move the set_bit to before the get (and also set!) and
> clear the bit again in case the operation fails, as so:
> [...]
> What's your opinion?

I agree: leave it out of this series, and fix it in all drivers in a
separate RFC. Your fix looks right to me. Patch 22 already clears the
bit when a write fails, so it fits.

> It's true that patch 14 could use some more explanation of why caching is
> important for the iD14 driver (write-only values) and also that it was
> previously not implemented because all EVO4 values are readable and most
> are volatile. Let's also add a note that the bot discovered the race
> condition on elem->cached which will be addressed more generally in a
> future RFC series.

Here is what I'd add to the patch 14 message, after "In preparation of
id14 support, add control value caching.":

    The iD14 has write-only controls: a GET on them stalls or returns a
    value that is not the control's. The driver must keep the value it last
    wrote and return that on a get. The EVO4 did not need a cache: all its
    values are readable, and most are volatile.

    On the EVO4 the driver now caches the mixer. Cached controls lose the
    volatile flag, a UAC2 status interrupt clears the cached value, and
    mixer->lock serializes the transfers and the cache.

    sashiko-bot found a race on elem->cached. The status interrupt clears a
    cache bit without that lock. A get that reads the device at the same
    time then sets the bit again and keeps a stale value. The generic
    USB mixer has the same pattern. A separate RFC will fix it in the
    drivers that have it.

The second paragraph answers the bot's other point on patch 14 (the
EVO4 changes). Is that OK, or would you change it?

> I'm not certain, however, what details should be added to 3, 4 and 5
> without making everything overly verbose.

I left 4 and 5 as they are. With the Fixes tags, patches 3 and 8 get
one paragraph each, so that the tag has a reason. Patch 3:

    Move the access flags from snd_ctl_evo_info() to the control template,
    so that they can include TLV_READ. This also fixes a bug:
    __snd_ctl_elem_info() replaces uinfo->access with the element's access
    flags. So the VOLATILE flag never reached user space, and with
    CONFIG_SND_DEBUG the assignment in the info callback triggered a
    snd_BUG_ON().

Patch 8:

    Before this check, a short read returned a partly uninitialized buffer
    as a control value, and nothing detected a short write.

Patch 10 stays as it is, as you said.

I'll send v4 when you are happy with the text above and with patch 22.

Thanks,
Will
