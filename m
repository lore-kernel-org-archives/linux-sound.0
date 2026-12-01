Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100121;
	b=yw3HVTdi7NYsVnm/vrIRIyAFBT+obi8F8zLlQxgo+X4MlyVX/q7pcmrGDLK24u+81lSj
	 jOx+qG96jyPAeYgXEiDD5yDN1L+YmujFZDvvaUmwf4cIZ52Dlw1y8bDC43mYLFEBuPG2s
	 inLsEyG5afBYmIXoK4IybT3ixuBnSJ4ptyeV+fpj5kfMpPbYfQ4vCbkeOJbVG/0WCVZgk
	 yhGjuzwEtjuWyl/eaHszRXzKG+Gnlt17LJn2DOH+ucDsddQYXfy0FN2tG1nSFiR2Wu8BG
	 teXEWtkcwBPZIp3UJ97l28XMFzaL54tTr/+ZWeLXioZW6DcWYSJ7N2hKY7/iegL2elA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3Cg+b3lbmAwF1YNKsdCYyAE5/ljv3O4l/ek3p3JSVn0=;
	b=GwZZunQ6XiW112mzQeHYLQxxVmtvKvP4F9z6PdSADtTFAoHYGXLwmK7Jjsc3b6h/OujK
	 BV4Y34YEwM6Lf7RsfRbDghkM8wbmxKaXoKXZye+Cw1bIpfe6jA9JV8bv+XsdOegP9C3gX
	 mYkDTghFmXEWybkE7tiW2qnvgy163nd60nl+QmSYFlWsX4AknUeAcZjFSsNJdrPGdZHgS
	 1RpfbJwxgCfMCNaYUwYDKDWt6oRQoSIsR0XbWaHrWvnYY/O4XC8Bfz3VzXofvEfCfQW1r
	 bCBiXGBzg6zzSEkzhrghWcT782xCYQ2UQpSQcfiMD8gasfOIK2iGmg9YNLCYq+i/ryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gL8A1y/K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451EF606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 04:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gL8A1y/K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEFFC1F00893;
	Tue,  1 Dec 2026 04:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796100121;
	bh=3Cg+b3lbmAwF1YNKsdCYyAE5/ljv3O4l/ek3p3JSVn0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gL8A1y/KIQkpSjqbBGyQEGN5HthHohrLDu8qaogGQlbQJTsxoz9Bht6cas2BXpR8g
	 XnWWae262DtSoBOfE7efC/s4ESX5ptXzv4wffRJ3Rd0u/5aSUP8AEKPpULsjyEfXDe
	 lB4i9aP4u2oSq9akxAhyTzewvK/kVo7X6L7WTjwrn442izt7phSOlfHXRgYtmbhoOB
	 lNycbCqj/acJI1vrlj8gBze4XDi2uG02zM3h0C1YHw+iIdDos7Xk3IKaVKyDcDwF6C
	 CDFo0xZ5CMFYp3ze1Cdr089hN9hdLnJvF4R65iJ4bEItYY170g+sasIGnC7DtSg5HG
	 LUzYlfKUR9ueA==
Message-ID: <sashiko-outbox-242531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: ALSA: hwdep: struct snd_hwdep is kfree()d while open files, an
 in-flight ioctl and delayed close() still use it (UAF)
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?5b6Q5pmX57+U?= <xuhx@hust.edu.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <77e8810e.4497.1a22fdf6af5.Coremail.xuhx@hust.edu.cn>
References: <4c7f9772.192e1.1a17d5c2ed5.Coremail.xuhx@hust.edu.cn>
 <2026102727-data-sequel-ce41@gregkh>
 <77e8810e.4497.1a22fdf6af5.Coremail.xuhx@hust.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 04:42:00 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ALSA: hwdep: invalid container_of() on dev pointer in
  snd_hwdep_dev_release()
- [High] ALSA: hwdep: UAF of private_data and dangling ops after
  snd_hwdep_free()
- [High] ALSA: hwdep: missing Signed-off-by trailer in commit message
- [Medium] ALSA: hwdep: memory leak of hwdep in snd_hwdep_new() on
  device alloc failure
- [Medium] ALSA: hwdep: unlocked get_device() race after lookup in
  snd_hwdep_open()
- [Medium] ALSA: hwdep: missing device disconnect check in
  snd_hwdep_open() retry loop
--

commit c91a81d33c679fad4b88ac880eb3238645faac83
Author: =E5=BE=90=E6=99=97=E7=BF=94 <xuhx@hust.edu.cn>

> ALSA: hwdep: struct snd_hwdep is kfree()d while open files, an in-flight =
ioctl and delayed close() still use it (UAF)
>
> An ALSA sub-driver that registers devices on a live card -- here the
> emux wavetable drivers (snd_emu10k1_synth / snd_emu8000_synth) behind
> the sequencer device framework -- removes its hwdep device with
> snd_device_free() on its own remove path.  That synchronously runs
> snd_hwdep_dev_disconnect() -- which only briefly takes register_mutex
> and hwdep->open_mutex, wakes the open waiters, unregisters the minor
> and drops off the registry, without waiting for hw->used to drop and
> without replacing any file->f_op -- and then snd_hwdep_free() kfree()s
> struct snd_hwdep.  Every open /dev/snd/hwC*D* fd keeps
> file->private_data pointing at the freed object: in-flight ioctls
> dereference it (hw->ops, hwdep.c:251-252), a close() runs
> snd_hwdep_release() on it (hw->card->module read, mutex_lock on the
> freed open_mutex, hw->used--), and a future open() fails with -ENODEV
> while the dangling fd stays armed.  We reproduced both shapes on
> vanilla 7.3: a deterministic variant (hold an fd across the sub-driver
> free, then ioctl+close) hit six distinct use-after-free reports inside
> snd_hwdep_release() (+0x2b the hw->card->module read, +0x4e/+0x5a the
> freed open_mutex, +0x80 used--, +0x9b/+0xb3 wake_up), and an in-flight
> variant (ioctl hammer racing the free) produced 119 reports
> (snd_hwdep_ioctl+0x11f reading hw->ops, snd_emux_hwdep_ioctl+0x73
> walking hw->private_data into the freed emux).  The sequencer device
> framework holds no module reference for bound devices and the hwdep
> f_ops owner is the ALSA core module, so `rmmod snd_emu10k1_synth` is
> not blocked by the open fd.  Removing the sub-driver requires root;
> holding and using the fd needs no privilege.
>
> The detailed description:
>
> * Test environment / affected version
>
>   Linux version 7.3.0 (gcc 13.3.0, GNU ld 2.42) #6 SMP PREEMPT_DYNAMIC
>   -- vanilla mainline 7.3 release tarball, KASAN enabled, QEMU/KVM
>   x86_64 guest.  The emux/sequencer/virmidi code is the byte-identical
>   in-tree modules (built from an unmodified tree with a config variant
>   that only adds SND_EMU10K1/SND_SYNTH_EMUX/SND_SEQ_* as modules);
>   sound/core/hwdep.c and sound/synth/emux/* are byte-identical to
>   mainline 7.3; line numbers below are from 7.3.
>
> * Mechanism
>
>   - Open side holds no lifetime guarantee for the object:
>     snd_hwdep_open() pins the card (sound.c:111) and the card module
>     (hwdep.c:88) only; the emux hwdep registers no ops.open/release
>     (emux_hwdep.c:126-129), so opening pins no sub-driver module at
>     all; success stores file->private_data =3D hw (hwdep.c:132) and the
>     f_ops owner is the ALSA core module, so the fd outlives any
>     module unload.
>
>   - Remove side is synchronous and does not drain:
>     snd_emux_delete_hwdep() (emux_hwdep.c:147) -> snd_device_free()
>     -> __snd_device_free() -> snd_hwdep_dev_disconnect()
>     (hwdep.c:455-473: register_mutex + open_mutex held only briefly,
>     wake_up(open_wait), minor unregistered, list_del_init) and then
>     snd_hwdep_free() -> kfree(hwdep) (hwdep.c:346).  There is no wait
>     for hw->used =3D=3D 0, no f_op swap, no cancelation point.
>
>   - Whole-card removal triggers the same free chain nested inside
>     snd_device_disconnect_all() (the seq device's device_del()
>     synchronously unbinds the sub-driver, whose remove calls the same
>     snd_device_free()); there snd_card_disconnect() has already
>     swapped file->f_op to the dummy shutdown ops, so only syscalls
>     that are already in flight (past the f_op dispatch) can hit the
>     freed object -- a narrower but real window, and it happens before
>     the "wait until all files are closed" barrier runs.
>
>   - An open() parked inside its retry loop (hwdep.c:116-118: unlock ->
>     schedule -> relock) is woken by the disconnect and then takes the
>     mutex / reads hw->card->shutdown on the freed object; with
>     exclusive=3D=3D1 but used=3D=3D0 (the emux hwdep registers no ops.ope=
n)
>     the loop can even complete successfully on the disconnected,
>     about-to-be-freed device.
>
> * Trigger model
>
>   Two parts, both reachable on a soundfont-capable card
>   (emu10k1/emu8000 with the snd-emux-synth sub-driver loaded):
>
>     - the unprivileged part: open /dev/snd/hwC*D2 and use it (the
>       exclusive flag limits concurrent openers, not lifetime);
>
>     - the privileged part: `rmmod snd_emu10k1_synth` (or sysfs
>       unbind) while that fd is open or an ioctl is in flight.
>
>   Consequence: use-after-free reads/writes on struct snd_hwdep
>   (including mutex_lock() on the freed open_mutex and an
>   hw->ops.ioctl function-pointer load), plus a second-order UAF into
>   the freed emux private data.
>
> * Reproducer (attached: synthrace.c, fwmr_test.c) and results on 7.3
>
>   synthrace.c registers a REAL emux on a virtual card through the
>   exported emux API with exactly the snd_emu10k1_synth_probe/remove()
>   shape (snd_emux_new -> ops -> snd_emux_register creating the real
>   /dev/snd/hwC0D0; snd_emux_free() is the sub-driver remove body).
>   Zero kernel source modification.  fwmr_test.c is the userspace
>   side.
>
>     # controlled/deterministic (fd held across the free):
>     insmod synthrace.ko
>     ./fwmr_test mr02hold 4 &     # open, probe, hold, then ioctl+close
>     sleep 2
>     echo 1 > /sys/module/synthrace/parameters/free   # snd_emux_free()
>     # in-flight variant:
>     ./fwmr_test mr02hammer 20000 &               # ioctl hammer
>     sleep 2
>     echo 1 > /sys/module/synthrace/parameters/free
>
>   Results (7.3, 2 vCPU, KASAN):
>
>     - deterministic hold: first close after the free reports
>       slab-use-after-free at snd_hwdep_release+0x2b/0x4e/0x5a/0x80/
>       0x9b/0xb3 (six distinct accesses on one close);
>
>     - in-flight hammer: 119 reports -- snd_hwdep_ioctl+0x11f
>       (hw->ops read) x60 and snd_emux_hwdep_ioctl+0x73 x59; reopen
>       after the free returns -ENODEV as expected.
>
> * Suggested patch
>
>   Anchor struct snd_hwdep's lifetime on its embedded device: a custom
>   release callback performs the kfree(), every open file takes
>   get_device(hw->dev) and every release path puts it back, and
>   snd_hwdep_free() only drops the card/registry reference (the
>   private_free ordering is deliberately unchanged).  The complete
>   patch against 7.3 follows (also kept as patch/0001-fw-mr02.patch);
>   happy to rework per review.
>
> ---- patch begins ----

[Severity: High]
The commit message is missing a Signed-off-by trailer and still contains
the "---- patch begins ----" separator line.

> diff --git a/sound/core/hwdep.c b/sound/core/hwdep.c
> index fb9034897c561..eebb1328b100b 100644
> --- a/sound/core/hwdep.c
> +++ b/sound/core/hwdep.c
> @@ -84,8 +84,10 @@ static int snd_hwdep_open(struct inode *inode, struct =
file * file)
>  		return -ENXIO;
>  	if (hw =3D=3D NULL)
>  		return -ENODEV;
> +	get_device(hw->dev);

[Severity: Medium]
Can hw be freed before get_device(hw->dev) runs here?

snd_lookup_minor_data() (and snd_lookup_oss_minor_data()) takes a
reference only on card->card_dev and drops sound_mutex before returning
hw.  Pinning card_dev does not block snd_device_free(card, hwdep) on a
live card:

CPU0                              CPU1
snd_hwdep_open()
  snd_lookup_minor_data()
    lock(&sound_mutex)
    get_device(&card->card_dev)
    unlock(&sound_mutex)
                                  snd_device_free(card, hwdep)
                                    snd_hwdep_dev_disconnect()
                                    snd_hwdep_free()
                                      put_device(hwdep->dev)
  get_device(hw->dev)  <-- use-after-free

In addition, if snd_hwdep_open() sleeps in its retry loop and is woken by
snd_hwdep_dev_disconnect() during sub-driver removal on a live card,
hw->card->shutdown is still 0:

sound/core/hwdep.c:snd_hwdep_open() {
    ...
		set_current_state(TASK_INTERRUPTIBLE);
		mutex_unlock(&hw->open_mutex);
		schedule();
		mutex_lock(&hw->open_mutex);
		if (hw->card->shutdown) {
			err =3D -ENODEV;
			break;
		}
    ...
}

Because the loop never checks under hw->open_mutex whether the hwdep
device itself was disconnected (for example via list_empty(&hw->list)),
open() can proceed and succeed on the disconnected device.

[ ... ]

> @@ -337,6 +342,18 @@ static const struct file_operations snd_hwdep_f_ops =
=3D {
>  	.mmap		=3D	snd_hwdep_mmap,
>  };
> =20
> +/*
> + * The struct snd_hwdep memory itself is freed by the embedded device's
> + * release callback once the last reference (an open file) is dropped;
> + * snd_hwdep_free() only drops the card/registry reference.
> + */
> +static void snd_hwdep_dev_release(struct device *dev)
> +{
> +	struct snd_hwdep *hwdep =3D container_of(dev, struct snd_hwdep, dev);
> +
> +	kfree(hwdep);
> +}

[Severity: High]
Does container_of(dev, struct snd_hwdep, dev) compile or compute a valid
pointer here?

Since 897c8882df58 ("ALSA: hwdep: Don't embed device"), struct snd_hwdep
is no longer embedded around struct device:

include/sound/hwdep.h:struct snd_hwdep {
    ...
	void *private_data;
	void (*private_free) (struct snd_hwdep *hwdep);
	struct device *dev;
    ...
};

Because struct snd_hwdep::dev is a struct device * allocated separately by
snd_device_alloc(), container_of() fails its pointer-type static_assert at
build time.  Even if cast around, subtracting offsetof(struct snd_hwdep,
dev) from the standalone struct device pointer passes a bogus address to
kfree(), while overwriting default_release_alloc in hwdep->dev->release
leaks both the struct device and struct snd_hwdep allocations.

>  static void snd_hwdep_free(struct snd_hwdep *hwdep)
>  {
>  	if (!hwdep)
> @@ -344,7 +361,6 @@ static void snd_hwdep_free(struct snd_hwdep *hwdep)
>  	if (hwdep->private_free)
>  		hwdep->private_free(hwdep);
>  	put_device(hwdep->dev);
> -	kfree(hwdep);
>  }

[Severity: High]
Even if struct snd_hwdep itself stays allocated until the last file closes,
does this still leave hw->private_data and hw->ops exposed to
use-after-free on open files?

When a sub-driver calls snd_device_free(card, hwdep) on a live card,
snd_hwdep_dev_disconnect() does not swap file->f_op or drain in-flight
operations, and snd_hwdep_free() immediately runs hwdep->private_free()
and returns to the caller:

sound/synth/emux/emux.c:snd_emux_free() {
    ...
	snd_emux_delete_hwdep(emu);
	snd_sf_free(emu->sflist);
	kfree(emu->voices);
	kfree_const(emu->name);
	kfree(emu);
    ...
}

Any in-flight or subsequent ioctl(), read(), write(), poll(), mmap(), or
release() on an existing fd still dispatches through hw->ops (such as
snd_emux_hwdep_ioctl()), dereferencing the freed hw->private_data (emu) or
calling into unloaded sub-driver module text.

>  /**
> @@ -392,6 +408,7 @@ int snd_hwdep_new(struct snd_card *card, char *id, in=
t device,
>  		snd_hwdep_free(hwdep);
>  		return err;
>  	}
> +	hwdep->dev->release =3D snd_hwdep_dev_release;

[Severity: Medium]
Does the snd_device_alloc() error path right above this leak hwdep?

When snd_device_alloc(&hwdep->dev, card) fails, hwdep->dev is NULL.
Because kfree(hwdep) was removed from snd_hwdep_free(), calling
snd_hwdep_free(hwdep) calls put_device(NULL) and returns without freeing
hwdep.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/77e8810e.4497.1a22f=
df6af5.Coremail.xuhx@hust.edu.cn?part=3D1
