Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344671;
	b=xF8t4rLPMc/C0z4L9Me6PMnbI/pxxLpqkUxmoama4tyoHtqZZ0oPi/IhzzrZsX1f6EEA
	 jZhKP7Ucklq91I4vVOrrUbVr/D1HUyi35xcKHkVzQPppo3yAxGFfMhJwPTgCMWIz5+NXW
	 MOvVCr5s2IIQD++7rTSPWvWXjQX1qiqnve25c03tK2ISagMtHAkvK7aCtuk4w9L66sDPZ
	 +THa8a5Ks6BtSHY15tpfsawY+nzVXo/WdN5DulaRCJlotbI9mr6pUfE0xNwAKqHeaVtP9
	 1pRS5uYxisMscnNKo8R3epEiltN3uYrze4WeF1VcuvA+RuZbORYoF4Kd2YcgaV4srqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344671;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xdgUlzy3R834I4pMfPB1hlo4EVB2HGSt1LKuor26g68=;
	b=Q0YxD21Xx4gHGhrDzzXgHl6OGCh5DWowkKkb+5m7mELSYTaWZa0zzFFQJ1Hm6fIBChBp
	 fHYY5JntfaVbsXPIIP2Q+Yl2waIDtBo9nWX1zmo75HLSWiPulDKSkLWfQMDl3zmXvuSJQ
	 zn/b4PEOvJtfxtqLdgNm3+YyNXZEHN88v25tWO4gLgpxxtzjDIMcgf7CN4Dle4it6GXn/
	 BBY/rCxIeNNR2ZZxxGW8DxHrS2O/j10hSEGrOHgNGdDoD2r2SGhu1Z4Sdy+B1MRsoqp/v
	 /u8YgcFK0Fqgj1/zWp2d06yx3oN6Kzz2HudgFTxslXwGL+LcSxGKC0OJrTT6kTBPy9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JbY+Opl9;
	arc=none smtp.remote-ip=91.218.175.151
Received: from mta0.migadu.com (out-151.mta0.migadu.com [91.218.175.151])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3055606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 14:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3055606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JbY+Opl9
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JlPus4XnA9E54j4nHiclIeKkMabc4VpSxVMn8Q0dwzo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344669; v=1; x=1797949469;
 b=JbY+Opl9MSvrHKibzK0oHWx/o4D/6q+PDLAQUY4yfFXrsQQZMXlb0oNA112LMnLFqT8h3/7R
 pG45lm5U5DH4l/vbRTNK2uK1ISrVkTv15nrPoO2n6TucNFHvAVAZ0zvMAAfKICmWkDYZiguiw7R
 lzBuYST5DrSnlZ1aF0zzPusc=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 878d1865a7ecc582;
	Tue, 15 Dec 2026 14:24:28 +0000
X-Mizu-Trace-ID: 878d1865a7ecc582
X-Migadu-Flow: FLOW_OUT
Message-ID: <03cdeb59-0351-4900-b99e-8c069f314887@linux.dev>
Date: Tue, 15 Dec 2026 15:23:26 +0100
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
Subject: Re: [PATCH v3] soundwire: bus: use pm_runtime_get_if_active() in
 sdw_handle_slave_alerts()
To: "Liao, Bard" <bard.liao@intel.com>,
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
 "vkoul@kernel.org" <vkoul@kernel.org>
Cc: "broonie@kernel.org" <broonie@kernel.org>,
 "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
 "Basavaraj.Hiregoudar@amd.com" <Basavaraj.Hiregoudar@amd.com>,
 "Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
 "venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
 "Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
 "Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>,
 "Poojitha.N@amd.com" <Poojitha.N@amd.com>,
 "Richard.Gong@amd.com" <Richard.Gong@amd.com>,
 "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261210080704.631533-1-Vijendar.Mukunda@amd.com>
 <SJ2PR11MB842433AAEF2A083301E73735FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <SJ2PR11MB842433AAEF2A083301E73735FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


>> - If the manager reference cannot be taken (ret == 0, manager is not
>>   RPM_ACTIVE): request an async resume via pm_request_resume(mgr_dev)
>>   and return -EAGAIN without doing any I/O. slave->status is left
>>   unchanged and sdw_handle_slave_status() skips the update_status()
>>   notification for that Slave, since no alert was processed. -EAGAIN
>>   is consumed in sdw_handle_slave_status() and not propagated to its
>>   callers. This covers RPM_SUSPENDING (the primary deadlock case) and
>>   also RPM_RESUMING and RPM_SUSPENDED. Even if the manager is in
>>   RPM_RESUMING or RPM_SUSPENDED at the point of the check, there is no
>>   atomic guarantee it stays there: it can transition to RPM_SUSPENDING
>>   before pm_runtime_resume_and_get() is called, reintroducing the same
>>   circular dependency through a narrow race. Deferring for all ret == 0
>>   cases closes this window. A peripheral keeps its alert status pending
>>   until the interrupt registers are read and cleared, so it is reported
>>   again by the first PING once the manager is active.
> 
> The last sentence is not accurate for Cadence-based managers. The Cadence
> IP only raises the peripheral interrupt on a status transition, so a
> peripheral that stays in ALERT is not reported again by the hardware.
> 
> On Intel platforms the deferred alert is still recovered, but by the
> driver rather than by the hardware:
> 
> - RPM_RESUMING: intel_start_bus(), intel_start_bus_after_reset() and
>   intel_start_bus_after_clock_stop() all schedule attach_dwork at the
>   end of the resume callback. It re-reads CDNS_MCP_SLAVE_STAT 100ms
>   later, when the link is RPM_ACTIVE, and calls
>   sdw_handle_slave_status() with the current status, so the ALERT is
>   handled at that point.
> 
> - RPM_SUSPENDING: pm_request_resume() makes the link resume right after
>   the suspend completes, which also covers Peripherals that are not
>   wake capable.
> 
> Could you reword that sentence to say that the deferred alert has to
> be picked up again by the manager driver (e.g. attach_dwork on Intel),
> rather than relying on the Peripheral to report it again?

Ah, thank you Bard for this.

I don't fully recall why we added this functionality in "soundwire:
cadence: re-check Peripheral status with delayed_work" 2+ years ago.
It's described as a defensive programming scheme but now this looks
really needed.

>> - If the manager reference is taken (ret > 0, manager is RPM_ACTIVE):
>>   proceed with pm_runtime_resume_and_get(&slave->dev) to resume the
>>   slave. Holding the manager reference prevents the manager from
>>   entering RPM_SUSPENDING while the slave resumes, closing the deadlock
>>   window for all slave PM states.
>>
>> - If ret < 0 (-EINVAL, PM disabled on manager): fall through without a
>>   manager reference. PM being disabled means no suspend/resume callbacks
>>   run, so no deadlock risk. This is consistent with the original -EACCES
>>   exemption for the slave.
>>
>> pm_runtime_resume_and_get() is used for the slave (instead of
>> pm_runtime_get_sync()) because it does not increment the usage counter
>> on error, simplifying the error-path accounting. Introduce have_pm_ref
>> and have_mgr_ref booleans to guard the pm_runtime_put calls at io_err:
>> so they are only reached when a reference was actually taken. The
>> manager reference is released at the new mgr_put: label after io_err:.
>>
>> The Slave status is set to SDW_SLAVE_ALERT only after the Slave has been
>> resumed, so a failed resume leaves slave->status unchanged.
>>
>> Fixes: aa79293517b3 ("soundwire: bus: fix io error when processing alert event")
>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> 
> With the commit message updated:
> 
> Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>

feel free to add my tag as well with the commit message updated.

Reviewed-by: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>

For AMD and QCOM, additional work might be needed but I have zero
knowledge of the hardware.



