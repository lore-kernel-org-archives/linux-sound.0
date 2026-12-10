Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912418;
	b=ghXQcb7Ysxz1p15LYnDP7C9ZZ7pBS4GSR2EP/yg/1unZjQ7ANLDWVImPMEQQGRFfPy0l
	 sO1HJXqf8IbBNYATiZXSJjhB5mjYVRGhY5xEA4mkQVnfMKgrjRJYukXTfn6POXFU1L6dX
	 ht02jzE5JI6l1XwjbZhwOnP4HnYOxuPF0TRvr/s9xpruWHXqpa3rHZigVIzs20I1Afskx
	 Vgd09/WY7pwXoUOOPHn/4hqIdO0hSns7JSKXH8uWC8surC9XZ92n67LxYOLHEVjVUjdOR
	 +fgOtmlHpjxeGuLTHPB7oJh0nL8HjLBzM0acDPi5kgQy4L4usSBC6rKwKTixuN3eNWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912418;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Sr6Jay/dHF8KYlp//WDGleK/5WXX1LbDOTaOBzNBAYw=;
	b=kYku6iu8s55RXwcvPYWd+xBibB1AD1Q5gozw9B/FgMJ9/d0XzUM4PVKB7gguFDxJ/SIN
	 UQK3dX9VmNpvyFf/EinEAsZhEXHHZsjhUVSsHCWodAVFTqAQVXcMQExd7JxNbkMW3Nw+1
	 i4maRBkXX7j02sUrMRJkSIRUvXGF/N3uHVgMsx2o3f3mbWGRUvPrGVLuy40DKF0C6s18z
	 rU/lUz7ix9KOq3++1DsrY54YPWS92iWKsKtH+Exv2MMQ5Ypg91h+O9hpCz6t4aeuYSVfx
	 KvKcgkBkm4gPexUj7zZd1dQVGM3A6bs5DyYUdKICU/ciIKWagv6Xz6Vd+EAxmDHuE1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A23606A327
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A23606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8633b750a12so1109122a34.2
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:20:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912416; x=1797517216;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sr6Jay/dHF8KYlp//WDGleK/5WXX1LbDOTaOBzNBAYw=;
        b=Si19hRpAeTj8D1U85wxXsamJ+02Z6DgiYt4iqa7zujGI9iZ1oENRYKvWALXMYWtyGh
         1WdW9OaIO1eogZvwvuNU285INTtkwyHeLYQVhXa9mg7qfJbmR6cs/qTC4kbZAdksSzGJ
         JrrYrnkPdHEN0Pg0FZi8QoXZ17FYQKFsaswzx9enVqP8qUCr8LhqdgSlayQH6ma7csHn
         XzyUW2RQa5VcTk3dFJSnq/xvJVQ8/YBU11OTXoBRFEBbf8KhShfBFxipR31nkexmAbwT
         vVk+4Rapx/5GJwoboAO3j0ryb+vQdm1UMdXd72XuA/b9kwp63fY82SQKNgiMlFB3Rwqw
         Yinw==
X-Forwarded-Encrypted: i=1; AL+hErFJPI8sonQzacUeuXvPuwJRt0CELvGcjn1JjD6KGN4/Hr0bs05xK7s7x+Pz61bfMbtKBNrIQzWGZ/ZISw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/LSnWfFK50fyrzfquFNuBH4ZLaiSlyT2TAbAYIiD5ar4spXKcs
	lZsPSx+Nc6UwRL63a5TsBscbpqX0Pc0mkIoUO7Lcv1jAi41703t5ixNvfVRxw4E=
X-Gm-Gg: AZFdTZedjBeW3odD8AOa114XX9VrG5mwp161qObOyzwerZYIPBrvzqlqfkABTNWqmyx
	f1brFplRa6SFDK1XtRNoXQRXmMIQyA0iqBz35JgP/p5QemN4vOsIliFgq9ptNieqY1nUIDeUwVT
	K+7T60bCKj3BLuDGsIGzKdDQCaJ9RrVALh5iding+PRofCF1kPbdZvGmgcudGZhMJgjkJy0n65O
	MVQrun44KrFel+Vgen6ByfrbgZhvAzfIlaP9fT2QOqTzxxNagk6o8U06o3mJ6c4vf7lvagrAtl+
	LVuNFA4TmSIBOWfFyQA3ZzDnrKH7Bx4Vy2MvDwd72fO4e1I4ILmyxvN3ei14YBBuM5Twdc+N7CP
	LnHJSooV7mwHguLk4RL/DuNX55qVaIWc2OL1exDQOH5m5gH7L6AUJ6KBU1Xf9ZhL2C7iAktAP6L
	P1lNDrcqs/VzxfqeViAcuFWozYtMn11ecvmf5QaDa+kCgnfDtbSqWS7DnBhs8myPFXECDROa7dI
	qUNi3atH/cxxPPXjNVo8nPShliduR3fUJPCXaQCId3YV1Amvku3okDmOZM69yoZWcQ9Q1CnXYAK
	8xLRbn4jHjn8vMGzlfpcV/WMjTPhSkBpALrSCrv418JY4qLE3w00iDDiILupBuhzmK15kUD3xy4
	/T96fvP9yrEmFlBhKNPacWUk2
X-Received: by 2002:a05:6808:11c6:b0:543:50ad:baae with SMTP id 5614622812f47-57f93eb4204mr5326942b6e.63.1796912416559;
        Thu, 10 Dec 2026 06:20:16 -0800 (PST)
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com. [209.85.160.41])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9600a46bsm3908123b6e.4.2026.12.10.06.20.15
        for <linux-sound@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:20:15 -0800 (PST)
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4877837890fso1157658fac.2
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:20:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGtR6iPWG6RBnFHivA9SqoZV3c8ngR4QN770v+dG8iAtRigZsV8XigA+fANY6x1vvRTD8TmsJhbFenrsQ==@vger.kernel.org
X-Received: by 2002:a05:6870:f614:b0:4a7:4cd1:6f37 with SMTP id
 586e51a60fabf-4f510c6d034mr4820580fac.19.1796912415708; Thu, 10 Dec 2026
 06:20:15 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143431.19529-1-fourdollars@debian.org>
 <20261209143431.19529-2-fourdollars@debian.org> <87se058qa7.wl-tiwai@suse.de>
In-Reply-To: <87se058qa7.wl-tiwai@suse.de>
From: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Date: Thu, 10 Dec 2026 22:20:03 +0800
X-Gmail-Original-Message-ID: <CAAT15mMz_DQ0UJ7a8fAmFKV5viDrRXoHV2_JPgzrGaMh+8+rjw@mail.gmail.com>
X-Gm-Features: Aa3M54q_hLCpmVq6WTFTGOgmFU-RyrS6f0O7yZAMwNc5ukw5YuhLawGxoTRW89Y
Message-ID: <CAAT15mMz_DQ0UJ7a8fAmFKV5viDrRXoHV2_JPgzrGaMh+8+rjw@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] ALSA: hda: Fix unbind PM/jack teardown ordering
 and skip blocked jacks on poll
To: Takashi Iwai <tiwai@suse.de>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, Andrea Righi <arighi@nvidia.com>, 
	linux-sound@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:59=E2=80=AFPM Takashi Iwai <tiwai@suse.de> wrote:
>
> On Wed, 09 Dec 2026 15:34:29 +0100,
> Shih-Yuan Lee wrote:
> >
> > Fix three core HD-audio codec teardown and jack-polling races:
> >
> > 1. In hda_codec_driver_remove(), driver->ops->remove() currently runs
> >    before snd_hda_codec_cleanup_for_unbind() calls pm_runtime_disable()=
.
> >    Because __device_release_driver() drops its runtime PM reference bef=
ore
> >    invoking device_remove(), pm_wq can run hda_codec_runtime_suspend() =
->
> >    driver->ops->suspend() concurrently with or after ->remove() frees
> >    codec->spec, causing a use-after-free.  Pin runtime PM active with
> >    pm_runtime_get_sync() across ->remove() and
> >    snd_hda_codec_cleanup_for_unbind() (canceling jackpoll_work again in
> >    case resuming re-armed it), then drop the reference with
> >    pm_runtime_put_noidle() once runtime PM is disabled.
>
> This is OK, but if we do, the coverage of the runtime PM could be
> widen.

Makes sense.  I'll split this into its own patch and widen the
pm_runtime_get_sync() / pm_runtime_put_noidle() coverage to start right
after the ext_ops check (around codec_bind_lock and the rest of the
teardown up to snd_hda_codec_cleanup_for_unbind()).

>
> > 2. In hda_codec_driver_remove(), snd_hda_jack_tbl_disconnect() runs bef=
ore
> >    driver->ops->remove(), unregistering jack->input_dev while codec-pri=
vate
> >    delayed jack detection work (canceled in ->remove()) may still call
> >    snd_jack_report().  Move snd_hda_jack_tbl_disconnect() after
> >    driver->ops->remove().
>
> This looks like a wrong fix.  Conceptually, disconnecting before the
> remove is the right procedure.  The problem is rather the core jack
> layer calls input_unregister_device() that also releases the
> resources.
>
> I guess this should be changed in the core side.  e.g. take the
> refcount before calling input_unregister_device(), then
> input_put_device() at the device free callback for the jack.

Got it, I'll drop the bind.c reorder and fix this in sound/core/jack.c
instead (taking input_get_device() before input_unregister_device() in
snd_jack_dev_disconnect() and calling input_put_device() in
snd_jack_dev_free()).

>
> > 3. In snd_hda_jack_set_dirty_all() and snd_hda_jack_poll_all(), skip ja=
ck
> >    entries with block_report set so software-managed or transitional ja=
cks
> >    are not overwritten with hardware pin sense during jackpoll_ms ticks=
 or
> >    resume.
>
> This has nothing to do with the above two?  Better split.
> Overall, there is no reason to mix all those in a single patch at all.

Right, I shouldn't have bundled them together.  Also, as the bot
pointed out, overloading block_report would break ca0132 and cm9825.
Would a separate flag in struct hda_jack_tbl (e.g. sw_managed) in its
own patch be acceptable for pins without mechanical jack sense?

Also, would you prefer the two core fixes (sound/core/jack.c and
bind.c) sent separately first, or kept at the front of v4?

Regards,
Shih-Yuan Lee
