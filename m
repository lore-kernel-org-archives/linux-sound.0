Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071023;
	b=LaBTfCTzj4U/P5tFVNmqVoMoo7cuppp+xpsVV9kSUCogMvLyO4FcCRWPeyaJwcYnhhdB
	 UUmirwPgeSSGTOQQe0PA5N3MfSoYJsktFsChLxQUVqCwX1hB5MJAJX5AUcQ8xOdCf8l1g
	 jO2nnTZvbH2cFjFD20t8x6lrpPelQbuxeADUbqc3ifEzCvgJ94F5bhmpBr2OmhJokDitJ
	 6goIAiz1HhECg1GGMaf309xwduYEsnAEvPswbNKnF1oZJM6DAeSd3j3U8bIY3k74Qieas
	 lRF4dLqOrss4mgdRlhEEZC5tn/v6sIxarYdoL8pTLgz3NojySDAJtYBIKtyt3C8oW7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071023;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=MhKy200GuuTA98svdj3VPtx9IIZEr/xOr4GfbKp+JPs=;
	b=L9U+YBZCBuc9yg8KU4P6aaPwbU+Y4GkTiLy/iWHwom+SoPihZtYgco1P8w/WpxBJenJQ
	 sdYX1Rm3TvRuX9asPFmlpVoiPeuCaCOMEX3gjdJB0Q3u8CSQPO27yU0JWwI8/4jGs8mj4
	 +oTlrqTv+kfLrjV1t/TM1AMrxCMzUHk93BiELxZvDS1vUEct2aoyCfORILzlEtya09cOw
	 rex/L6/ebZu8g1deAsP+/ltUHeNg4k5rnxFM1T0nNcZWkeO34MDP34l/8zNeDdXq57X0W
	 GiuWoPYoN1x2vyI57C1ZfbKTsmlwzsczTCWwt2LhPuLzRLosItT9rWEnvgWDRVTgVwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PJSXBfyy;
	arc=none smtp.remote-ip=95.215.58.8
Received: from mta1.migadu.com (out-8.mta1.migadu.com [95.215.58.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A7E606A327
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A7E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PJSXBfyy
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=v7r9zDPtKra62XQqEPF1uR3oCaRgFL2ifJqGc3FyiaM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071020; v=1; x=1797675820;
 b=PJSXBfyyPEJPN2eMhD82qiYsBm/298o+HM1KTI7zMmebQ46nbUSd6vl8mqaPzycTOnRGaXsY
 GHHXT1T0IFoZ3j0TBW3oWUiwAAwuNyaTQg7vUx+NEZIgk2yqjudaGRh5OOF9oQIzyK6XNIx2QY5
 Jvo0Kdje7n0M236daImTk50U=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e75e80fc95dcbe3d;
	Sat, 12 Dec 2026 10:23:40 +0000
X-Mizu-Trace-ID: e75e80fc95dcbe3d
X-Migadu-Flow: FLOW_OUT
Message-ID: <d7c2bf62-6608-4bbb-80a2-cd5a19aa2c43@linux.dev>
Date: Sat, 12 Dec 2026 11:21:55 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] soundwire: master: set md->bus before device_register()
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Vinod Koul <vkoul@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>, linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261212043928.2933393-1-yuanfuxie@stu.pku.edu.cn>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261212043928.2933393-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 05:39, Yuanfu Xie wrote:
> sdw_master_device_add() attaches the master_node_groups attribute
> group to the device and calls device_register() before md->bus is
> assigned.  device_add() creates the attribute files and emits the
> KOBJ_ADD uevent before it returns, so the "revision", "clk_stop_modes",
> "clock_frequencies" and the other master sysfs properties become
> readable while md->bus is still the NULL returned by kzalloc_obj().
> 
> The show callbacks (revision_show() and friends) dereference
> md->bus->prop.* with no guard, so a read of any of these attributes
> during that window is a NULL pointer dereference and oopses the
> reader.  The attributes are 0444, so any local user who reads one of
> the new /sys/devices/.../sdw-master-N-M files in that window can do
> this; a uevent handler reacting to KOBJ_ADD lands naturally at the
> edge of the window.
> 
> Trace from a v7.3 KASAN test kernel with the soundwire-bus module
> built from unmodified sources.  A test module calls
> sdw_bus_master_add() for a platform device parent while a kretprobe
> holds device_register() for 1 s; the reader, pinned to the same CPU
> as the probe, reads the new revision attribute once the hold ends,
> while md->bus is still NULL:
> 
>  BUG: KASAN: null-ptr-deref in revision_show+0x30/0x50 [soundwire_bus]
>  Read of size 4 at addr 0000000000000278 by task cat/80
>  CPU: 0 UID: 0 PID: 80 Comm: cat Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   revision_show+0x30/0x50 [soundwire_bus]
>   dev_attr_show+0x3b/0x90
>   sysfs_kf_seq_show+0x129/0x1b0
>   seq_read_iter+0x2a3/0x7d0
>   do_splice_direct+0xe8/0x160
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000278
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> 0x278 is offsetof(struct sdw_bus, prop) plus the offset of the
> revision field in struct sdw_master_prop, taken from a NULL md->bus.
> 
> Assign md->bus before device_register() so the attributes always find
> the bus pointer set.  The assignment only needs the function argument
> bus, which is already valid at that point; the device_register()
> failure path only drops a reference and does not need changes, and
> bus->dev / bus->md keep their original position on the success path.
> 
> Fixes: 7ceaa40b930e ("soundwire: bus_type: add sdw_master_device support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested in a QEMU guest on a v7.3 KASAN + lockdep kernel, with the
> soundwire-bus module built out of tree from the unmodified v7.3
> soundwire sources: a test module creates a platform device parent
> (sdw-stub.0) and calls sdw_bus_master_add() with bus->ops == NULL, so
> the master device and its attributes stay visible after the call
> fails; a kretprobe holds device_register() for 1 s and the reader is
> pinned to the same CPU as the probe, so it runs once the hold ends,
> still before "md->bus = bus".  On the unmodified module this produced
> the report above in 3/3 runs; with this patch applied the same test
> read the attribute normally, with no report, in 1/1 run.  The natural
> window without the kretprobe hold was not tested.  master.c compiles
> under W=1 with zero C warnings, before and after the patch; that run
> builds the single file and stops at modpost, so it never links a
> module, and the soundwire-bus module loaded in the guest was built
> with the default options.  On current master the order of
> device_register() and "md->bus = bus" is unchanged; on that tree only
> git am and checkpatch --strict were run, no build or runtime test.
> 
> A reproducer is available privately on request.
> 
>  drivers/soundwire/master.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)

Sounds totally useless/overkill in practice but it's not wrong either.

Reviewed-by: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>

I don't think this belongs in any stable branch though.
