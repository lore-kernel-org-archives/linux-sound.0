Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798842166;
	b=z32Q0IFYldNTReQ++JK3lkREVXHM+J9I/KAgscDH/7y9aUav+zJMIYKQ0BSRiH2nsJXd
	 KVEbH5+YHBeNjSv/ZVzXmH2tCwM8lYf8klNjZMso0mYZn0rUayou3olCg6jcq5zq3dNTg
	 7EqLB1739QROr1eORibZGQxjR2uSxbU4OpVGeO8DRiEBZJilze14lNDc4X5qS12YEI87Z
	 hJE21NtHWfmTXdjxlNrHXB/l32QX5pSgjQ1/HhqjaT6KrtPEp7k+S6lrSpgWRAE+7LjMO
	 3Sgl3BJavq6hjcpYYTIjIy0p8lR4uMVdVeRAjXqiYIlb9ZF70Jql7nrVgATe+VeHGRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gp0cz5NgaErWZ+muN+hoj3TGgx0YlCWvoj6wsozumk8=;
	b=b3iEz8l7kUF+wg1vKW03eLONhmmzEYTYsdsSP3zCkOQ6qsTLmbxKe/pD06FxrBjyzJ44
	 cUjZiOptSC7RT4dl0z4z5KW78+oXeuavvgTYzq/QzRk8cdiOTGMTgNsksW7Nibj9L2xRg
	 d5bqv2zopUB3soQUJNAIQzYilR88BG7GPaogDV5wIPsSLYaYJ6gTBSzOdILz4BVWYm5lV
	 saREn7KCu9/AyzcP32qlbnplmT5X5GY0xTXy3Kmz7++lm/nu+b0sSNISYRbdNdAwrdoJG
	 LIcnW1mjwhgNHGCQ9iVMGEKwHoPjhEGxslB8O/Wrs1PQ12PI65tSDek+fkj5j3UqQ0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PBzf4TO+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF5E606A686
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 22:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF5E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PBzf4TO+
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5a89895a1dso448094066b.2
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 14:22:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798842165; cv=none;
        d=google.com; s=arc-20260327;
        b=qY9ZdrnIbMsD3sblfB+MDmMCLeff2jU7Z/IX3bCmXLsnaCUkynCQ4ptYsXMmOPtjvx
         8PvjHqtDBQ+sI/dzdBe13juUOTWPjbVYn2M0fJCPW9gHEQ7fH+lVQUXgqd4ok9K0SJwp
         6sGf0t5rtey2UIDzbuAj1I8lepjJ3UVnQDe6f6xxMTGQNjJxw+VuTecw3NksxZI5Mk6+
         hHkmm4bYi8QSxeh62jbXTcnf0cRwCSshwUmD/oOgW2Ve/kZEscosFhs8BU/mQL5JReSk
         Ddxdgwa9ITXs7mjZIWLdvRhcHuPEDASGRaiK69fsQ6tO5IseNmGjT9Hw62sziLxzXOpa
         zUpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=gp0cz5NgaErWZ+muN+hoj3TGgx0YlCWvoj6wsozumk8=;
        fh=Rxl/6jYchTc+l+VOQWUzs65mU6w8zEI2ieRSkJou/dQ=;
        b=gFf0rY4NAJP67wHu0ZxAyAMu32HGhJ2SWnd7mt/Vw3RUOQ9Tqu0LBVSbTwxFeztftw
         hYgG4yo+gZVEp+U0IKHNrunPn1P7cyl9As8UuyvbCvfucmtVsMD/cq8Q7PMPlxXuN1qA
         xuE8MUnlz5Ht/hHds/1T/YL2XbtqdgG3zXsdaq06PyfSUpk+8Gmpy59zCjBgaVC1+Pwn
         lYtWReviSf9Xde39uoLE/TwEdqjjh39Qf3+f9oSAvffPPL3FALvkQlWmtxMWCw6GgS6F
         y9Efg80bsZSN2Z1PCILaa9wVGhr83CSlBOJoREzL3FZKs8tL1OpmQhyiQNAT+70ZlFTI
         ngIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798842165; x=1799446965; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gp0cz5NgaErWZ+muN+hoj3TGgx0YlCWvoj6wsozumk8=;
        b=PBzf4TO+ucMx8coDCfhv1y0i2MUBeba9rQ+VBb0hGOGvX9Ol8jK406LP+Ssg/0L/yP
         Ne54nRWMcJH3N91P5u5HTRu441I3Ps9wBkrPJneJYgnXCHPH3kebhKyFpH4stiQpINkk
         SYdA4f0Es+TEp+YXGYYc0WuYcQUThc4gzPSbHJICwRhvnaZAAvbg9eJ8c/X/oS5R59Kj
         UaFsBnbUD6nB/OsJvrU7rywIXzm+RvgMAuMmHteG6LxDswlmQWdWyKZ4nXMGDcg8vPpI
         EDGSF77WoAx2nhqjbKjGnuCFt9b8Q63wSCA8wLabSb9jxUX9hN09KeggOSkGriwWkBsj
         DDqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798842165; x=1799446965;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gp0cz5NgaErWZ+muN+hoj3TGgx0YlCWvoj6wsozumk8=;
        b=zOJ/h5L+mtsGSiIw4VQdBzsuKGqjF7t7ZpAQ36tmScKL2QwnKc3buEo/Z+Pk+3ymgx
         vpfW4WvyJojIg/0SSn8/8ET/iMCBPuoVaTlU1/WhIIBI5SYg3z6BqfkI/K1hbncZT8GL
         D+YRy9EnTuebjrL69WILurWNIDivD6Bjyyxgl2zq+D1L1f6xLvSrMRIH9gMG5hcFLtAq
         T8+LjYqbhs7icHWrtKYh+dz6buFwnkFxbg+r/j126gfLfQPhyxLCs1JWMkJwTNCWJFEw
         x5UkeaKSd/9ZO6AUh6lRMYpl5fj4k7nJJiD62//8DjY727WJMpA0k51IMccy7Hu4NXEz
         dwJw==
X-Forwarded-Encrypted: i=1; AL+hErEe6Mc+hJUNio7rmRU3b1THsbSGuovccrafck5IBM7jefcHI/3nK2yORPx7WsvIFZ9zm3h+ohGBT5MXHg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzf8uZzoPh/x9Crpiv/hx+JZQ3mNAVndpB/hIkkcXSvk+EshL/
	c7R0+jHsVxWZ+pM6IMCbieEUx2BxVherW6h3lJceQTkPf34hCNpTE7W8orOEAA8IpF2v9Us4cyP
	CgtUfiFVh/SzuL5V7P/8lELos7p2QKFs=
X-Gm-Gg: AZFdTZcnqO2oLINnjpnBkDqiMyqA7xKWJxfkE4kPBJbShAuiKEmAoRcwFHDByoDZJ7q
	65MNFVYzSlUDLO4LgrTO/DyF3XLnMJgKhTchma7C3tDqturU5tiSfAUMdkGODGd5dU3Tx9NZead
	FdguMrPuSTjCCuFZOXp5V6/qsRGbTFde6jGf/i7+Mecq6cGtNNHvC4ML3GLZ/5pYSX21CMFwcPS
	ZPLWCOubqt6q6ipU/xRYaVk90VlL/R6XJZXsFd7BznjAUgvVX9E4MJQ4rpZjQ3JK2jab2ogJdTc
	OVJAZXGsT8Fm2HJVK/v4PAnLK/VtH2ObMhCfzIlbAy14ILCuaPwOoxzZcskWe99S9d1M3dGQD4X
	rtu8A4rNVqZrLae8mFVhSdJSQEDReC0oBMeI5u97GyQbDsSCDFvcSXyVb+A==
X-Received: by 2002:a17:907:2d08:b0:c55:8c17:378c with SMTP id
 a640c23a62f3a-c59ea811475mr1859495666b.20.1798842164394; Fri, 01 Jan 2027
 14:22:44 -0800 (PST)
Received: from 351440826816 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 17:22:43 -0500
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <243908d9-433d-495d-ac7a-d4f14f12da04@kernel.org>
References: <20261230-sound-autosuspend-fix-v2-1-76dce9916fd9@kernel.org> <243908d9-433d-495d-ac7a-d4f14f12da04@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 1 Jan 2027 17:22:43 -0500
X-Gm-Features: Aa3M54rSu_y6jNl5qsLZ9wAaoVJIgI5NPhn6tsUU4VR6NDbWe7NCYs6n58SSWcA
Message-ID: <CAMkDn1mY_r9Q-ZhvG_gAdzWkriVEY93jS7y1Xw36oiC=0b8WvA@mail.gmail.com>
Subject: Re: [PATCH v2] ALSA: hda: ensure PM runtime autosuspend is enabled on rebind
To: Joshua Crofts <crofts@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: linux-pm@vger.kernel.org, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Joshua Crofts <crofts@kernel.org> writes:

> On 30-Dec-26 10:10, Joshua Crofts wrote:
>> Since commit d1706f9da9f4 ("PM: runtime: call
>> pm_runtime_dont_use_autosuspend() on reinit()"), driver core disables
>> autosuspend on driver exit (unbind or probe failure).
>>
>> For HD-audio codecs, autosuspend is configured by the controller via
>> snd_hda_codec_set_power_save(), not in the codec driver's probe() callback.
>> When a codec driver is independently unbound and rebound (for example via
>> sysfs reconfig), snd_hda_codec_cleanup_for_unbind() calls
>> pm_runtime_disable() so pm_runtime_reinit() clears use_autosuspend, and
>> snd_hda_codec_register() later re-enables runtime PM without re-enabling
>> autosuspend.
>>
>> As a result, pm_runtime_put_autosuspend() suspends the codec immediately
>> on every PCM close instead of waiting for the configured autosuspend
>> delay, causing repeated resume delays during PCM probing (e.g. ~10 s
>> PipeWire/WirePlumber startup delays).
>>
>> Track whether autosuspend was enabled via snd_hda_codec_set_power_save()
>> and restore pm_runtime_use_autosuspend() in snd_hda_codec_register().
>>
>> Fixes: d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()")
>> Reported-by: German Pacenza <germanp1982@gmail.com>
>> Closes: https://lore.kernel.org/all/CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com/
>> Signed-off-by: Joshua Crofts <crofts@kernel.org>
>> ---
>> Changes in v2:
>> - Make use_autosuspend a separate bool to prevent tearing neighbouring
>>   bitfields (Sashiko)
>> - Add a mutex to protect power management operations (Sashiko)
>> - Fix typo in commit
>> - Link to v1: https://patch.msgid.link/20261217-sound-autosuspend-fix-v1-1-b1ff6cbdc36e@kernel.org
>>
>> To: Jaroslav Kysela <perex@perex.cz>
>> To: Takashi Iwai <tiwai@suse.com>
>> To: Joshua Crofts <joshua.crofts1@gmail.com>
>> To: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
>> Cc: linux-sound@vger.kernel.org
>> ---
>
> German, any chance you could test the v2 as well?
>
> Thanks!
>
> --
> Kind regards,
> Joshua Crofts
>
Tested-by: German Pacenza <germanp1982@gmail.com>

Everything seems to work fine
-- 
German Pacenza
