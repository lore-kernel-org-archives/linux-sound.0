Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548084;
	b=0BBk/vuRcjHmtZSHppxCLOiYiawk/Wb4rQ4/oqOZBDDvllJJ5SxGeRQjU+dLcF+SQFsW
	 mYj3FtF519PwSULj7RSP/vH0v8OGENZ95wW0zd6kGS6hy4O65nxKWW+RqArEHRG/1lgvP
	 qhUtU6DnczwUlTgmEftFgyPRK0bga+jYoe45SkavmTfQtOnmb7ufv5ngYc98LJSFLk/m2
	 cVHBHokqV4Fk53e7pxQDwmUCHT7cfe0NbhGuDhYaFcFRt7HjbN4Kmm8esYtPl721Sn4sx
	 DjUt/AhQCVU/sN7NBuwq7e84J/dqZCH7OwtRUMCfvDSCZ1RZ+XjmDY2WYYAcYIAlpCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548084;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=56Ia/34g4+HUuun85NyKauMh8+dOLIuZMtGJb5CNjKM=;
	b=PqNleJOl0XGTZWXq7E+nyCe/4oR5/xmRbtIuAE3k4QTG3ziVVwq5thaDyCqmUc63n+r6
	 p9z2E84EpqW9pRsl3e8O61gSYZpqWFbeSF1/l8Ip4Hr7EhHBQrMTPV+8wfRwsmTUFinvv
	 97L2mc/BcGvYbB2T3jfheumljpXDGUNI2HXf/LMoPei1XUGq37sKu4Ih1WOgur5+IVELd
	 HSW9PIZB+69mskX3rgvgPQHRrueHm5CHIKmzkhEk7mlXis42EhOgzulaRwyAFG26A3jNw
	 4TydYcpzANnaMAyj/2DKPOZWG6m/ef21l8fJjD6BAtKdnB25ohhaALUTxoVQMo/+HuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rOaK5Jse;
	arc=none smtp.remote-ip=91.218.175.208
Received: from mta0.migadu.com (out-208.mta0.migadu.com [91.218.175.208])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEE2606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 22:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rOaK5Jse
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=usW3eDPkLeIm0M017ZZVVJuep3q7JHBoFQjyNIuoGPU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797548082; v=1; x=1798152882;
 b=rOaK5JseDcP4kKpkVUZ9GrdoQv7KkpRIGY/5uzglYKNcSaf+Nx66Vhk84vldorCsoQc6MN3h
 Dhwz5QNOqjlfQkAINm1zI844YEDsvavNvZLjUov85CkUvPOqV5wHg5pGeFisHL00+/hG2PZKa9r
 QtO+g9IUGImuQD1nhHU59jy4=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aa860210db2edadb;
	Thu, 17 Dec 2026 22:54:42 +0000
X-Mizu-Trace-ID: aa860210db2edadb
X-Migadu-Flow: FLOW_OUT
Message-ID: <b5ab8d40-544c-4708-873b-be0a382cab90@linux.dev>
Date: Thu, 17 Dec 2026 22:48:44 +0100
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
Subject: Re: [PATCH v5 00/11] soundwire: amd: introduce hw_ops dispatch and
 split driver into revision-specific files
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111137.3576904-1-Vijendar.Mukunda@amd.com>
 <c6e77643-5494-4498-8078-b358661bb93d@linux.dev>
 <e367333e-0ba3-430d-bf5c-4147bc65ea56@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <e367333e-0ba3-430d-bf5c-4147bc65ea56@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/17/26 16:41, Mukunda,Vijendar wrote:
> 
> 
> On 12/17/26 20:15, Pierre-Louis Bossart wrote:
>> On 12/17/26 12:10, Vijendar Mukunda wrote:
>>> This series refactors the AMD SoundWire manager driver to replace
>>> direct calls to ACP6.3-specific hardware functions with a
>>> function-pointer dispatch table (struct amd_sdw_hw_ops). The goal is
>>> to make adding support for new ACP revisions a matter of registering a
>>> revision-specific ops table rather than scattering switch/case
>>> statements across the driver.
>>>
>>> The series also consolidates probe-time revision-specific assignments
>>> into explicit switch blocks, replaces fixed-size arrays in
>>> sdw_amd_ctx with dynamically-allocated ones sized from the ACP
>>> revision, and cleans up a few stale symbols and redundant
>>> initialisations.
>>>
>>> Background:
>>>
>>> The AMD SoundWire IP block was introduced on ACP6.3 and is shared
>>> by ACP7.0, ACP7.1 and ACP7.2 with minor register-level differences.
>>> The driver previously used a flat, hardcoded naming scheme
>>> (amd_sdw_*) with no mechanism to swap hardware implementations per
>>> revision. The amd_acp63_* prefix and the hw_ops dispatch table
>>> introduced here make the per-revision nature explicit and provide a
>>> clean extension point for future platforms.
>> I initially did a high-level read-through, no obvious issues or
>> objections.
>>
>> But then looking at the follow-up series which adds support for newer
>> hardware, it looks like the hw_ops aren't quite right - the common parts
>> still have switches to select a different behavior depending on the
>> hardware version. I would have expected the hw_ops to select the
>> behavior automagically without explicit branches in common code?
> The remaining switches in common code are intentional and kept there
> to avoid redundant code duplication across revisions.
> 
> The design draws a boundary between two categories. Operations that
> differ completely across revisions — init, enable/disable, interrupt
> handling, PM suspend/resume, and IRQ thread paths — are fully
> isolated behind hw_ops function pointers; adding a new revision
> requires only a new ops table with no changes to common code.
> 
> Functions where the bulk of the logic is shared and only a minor
> step differs per revision — register_dais() and amd_sdw_clock_stop()
> — retain an explicit switch for that step. Moving these into hw_ops
> would require a nearly identical implementation registered by every
> revision, trading one switch/case line for duplicated function
> bodies. The common path stays in one place rather than being
> scattered across per-revision files.
> 
> When the follow-up series adds a new revision it extends the same
> switches, which is the intended extension point for genuinely shared
> functions with minor per-revision tweaks.

The explanations make sense to me. I believe you could just add comments
to make it clear to the reviewer that the direction to use a switch vs.
an additional hw_ops abstraction is intentional, not an oversight. It's
a massive patchset and the changes between hardware versions seem rather
large, it's not easy to review without design hints.
