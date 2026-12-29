Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582729;
	b=iiK4zPp73e91joLLB0hugHQJXYCeGERTX0fPc1jpIdP947y3FK/c1ZhlQlyLxahxYekK
	 9D+DwdwSsNt4gVmedvRt5r5lWZWw68D1OFANplAquEVk/KhiDOrEFky1XhxTKOO/Dokyy
	 /c511HH8K5d2N9CnR7dyuI9oOc8iChAuMrelA86kEHyeClsmbSq41Cdzj1y4skuWmLA4V
	 sPv5/cMB/LqO43u7IuEU6hpfZPzza9MIWLcp58YgCAoimNVp8P17uMg8GT+u8M4SiDcVw
	 E4binClLVc1xr8wEV70IYXDMchTAsCAC/TOW3l8IkXLz+Ln/1ElVbZoTWqQANt52W7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582729;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AcDcu+kxb8j7VyPCys+MpVSat3DYjNnlj/EPqw+e3wY=;
	b=I5EypkKA0XwnzvCdbVBRWbu+VOcF3JNuLiRwlQ4sygcj8RkP8o4zH6Of15RSGk+uhsPi
	 1eOuTSIyjoiy5VNkZsi5I0RWBBYz4i2xlsqi8GXFFEhLYQtqtXYF47RXccSDrwhYpaxmj
	 UNNSehvnBWYRzmjwBUSh6j6URAfASOdUAHMN28kHm+j8Xkhgk93gncftoHxVA5lvOisnC
	 eDzfZHJtRJdbUHrTYqa+cP3ml9NFd1VChQeiPpUCWF6br3DGLHtDCg+nhanLmUcvsRYcB
	 mv0BR4VMdyT2SKdtrUmpQ6LqGl5Y6BM3JIPV9xMLjDcb8gE0T3VyqJtMeqwjlI4ZuHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZSqxe5V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8698606A31F
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 22:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZSqxe5V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62C251F000D9;
	Tue, 29 Dec 2026 22:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798582729;
	bh=AcDcu+kxb8j7VyPCys+MpVSat3DYjNnlj/EPqw+e3wY=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=dZSqxe5VhrdxPFggQUQaWL2gf2XSLgs4wP73R/qePcIify6HvdKbq8tCZVwHrCeBN
	 dGCm8n509B3ZCcXe4ee9tx8An57Z/WYwBbsdXU0oqU6EmUr3YlFlavRMoWunDOWxM6
	 a4ch4HGBWSQ0CbHzQuUXQnxcaIczRiLS2GKv8oCQsCEuj4924hmTFHOOjoSyrlK+tZ
	 StxjQIqDWU3xh6LTzmpU+nY7fpVgXfY3ah//NEZzUxW9mslA3erWbVb0AxBeZtyOAc
	 RdXJBwumYk16FuyAOIHufkr1nsoVqAoYVfPa40F/GTBxEKICv8OuvbLaAvywS2N+/8
	 tonKbMULmVI+g==
Message-ID: <db9a0545-adb0-4f8f-a250-2368a6eaca3a@kernel.org>
Date: Tue, 29 Dec 2026 16:18:47 -0600
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] cpufreq: amd-pstate: Ryzen 7 5800U stuck at 1.9 GHz until
 s2idle
Content-Language: en-US
To: Sergei Serdyuk <sergei@redleafsoft.com>, linux-pm@vger.kernel.org
References: <CABb-vWECfpvExH0DWazcAfdSm4nac5UjNR1P+AcagOMSY4asMw@mail.gmail.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <CABb-vWECfpvExH0DWazcAfdSm4nac5UjNR1P+AcagOMSY4asMw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/29/26 15:27, Sergei Serdyuk wrote:
> Hi Huang Rui, Mario and linux-pm,
> 
> I've been troubleshooting a reproducible CPU frequency scaling issue
> on my HP Pavilion Aero with an AMD Ryzen 7 5800U. I've used Chatgpt to
> suggest tweaks and experiments, and, after all failed, to compose this
> report.
> 
> When using amd-pstate, the processor appears to be restricted to its
> nominal frequency of 1.9 GHz after boot, regardless of workload,
> governor or power source.
> 
> A single successful suspend-to-idle cycle restores normal boost
> behavior until the next reboot.
> 
> Booting with amd_pstate=disable also restores normal boost immediately,
> without requiring suspend/resume.
> 
> Hardware and software
> ---------------------
> 
> Laptop: HP Pavilion Aero 13-be0xxx
> Product SKU: 3K1S7AV
> Motherboard: 8916
> CPU: AMD Ryzen 7 5800U (Cezanne), 8 cores / 16 threads
> CPU family: 25, model: 80, stepping: 0
> BIOS: AMI F.18 (also reproduced with F.12)
> EC firmware: 79.31
> OS: Linux Mint 22 (Ubuntu 24.04 base)
> Kernel: 7.0.0-56-generic (Ubuntu HWE)
> Also reproduced on: 6.8.0-155-generic
> Secure Boot: enabled
> Suspend mode: s2idle
> 
> I have not yet tested an upstream mainline kernel.
> 
> Steps to reproduce
> ------------------
> 
> 1. Boot with amd-pstate active, without suspending the laptop.
> 
> 2. Set the performance governor:
> 
>     sudo cpupower frequency-set -g performance
> 
> 3. Run a single-threaded workload pinned to CPU 2:
> 
>     sudo turbostat --quiet --cpu 2 \
>       --show CPU,Busy%,Bzy_MHz,PkgWatt \
>       taskset -c 2 timeout 5s yes >/dev/null
> 
> 4. Suspend the laptop using systemctl suspend, wake it, and repeat
>     the benchmark.
> 
> 5. For comparison, boot with amd_pstate=disable and repeat the
>     benchmark using acpi-cpufreq.
> 
> Expected behavior
> -----------------
> 
> The CPU should be able to boost above its nominal frequency under
> load immediately after boot, subject to thermal and power limits.
> 
> Observed behavior
> -----------------
> 
> Representative single-threaded benchmark results, with CPU 2
> at approximately 100% utilization:
> 
> Driver / mode                       Bzy_MHz
> -------------------------------------------
> amd-pstate active, after boot          1898
> amd-pstate passive                    1793
> amd-pstate guided                     1741
> amd-pstate active, after s2idle        4357
> acpi-cpufreq, schedutil                3970
> acpi-cpufreq, performance              3825
> 
> The problem persists across cold boots and warm reboots, on AC
> and battery power, and with TLP disabled.
> 
> Updating the BIOS from F.12 to F.18 did not resolve the issue.
> 
> CPPC configuration
> ------------------
> 
> With amd-pstate active, cpupower reports:
> 
>    Highest Performance: 166
>    Nominal Performance: 70
>    Lowest Non-linear Performance: 41
>    Lowest Performance: 15
>    Maximum Frequency: 4.51 GHz
>    Nominal Frequency: 1.90 GHz
> 
> The scaling governor and EPP are both set to performance.
> 
> Reading MSR_AMD_CPPC_REQ (0xc00102b3) on CPU 2 returned:
> 
>    Maximum performance: 166
>    Minimum performance: 70
>    Desired performance: 0
>    Energy performance preference: 0
> 
> These values were identical before and after suspend on kernel 6.8.
> 
> Core Performance Boost discrepancy
> ----------------------------------
> 
> On kernel 7.0 with amd-pstate active:
> 
>    /sys/devices/system/cpu/cpufreq/boost = 1
> 
> However, the individual CPU boost attributes show:
> 
>    CPU 0:      1
>    CPUs 1-15:  0
> 
> Reading the CPB disable bit directly:
> 
>    sudo modprobe msr
>    sudo rdmsr -a -f 25:25 0xc0010015
> 
> Returns:
> 
>    CPU 0:      0
>    CPUs 1-15:  1
> 
> Even CPU 0 remains capped at 1896 MHz under a pinned workload.
> 
> Attempting to enable boost individually:
> 
>    echo 1 | sudo tee /sys/devices/system/cpu/cpu2/cpufreq/boost
> 
> Returns:
> 
>    Invalid argument
> 
> Toggling the global boost attribute off and back on does not
> change the individual boost attributes or restore performance.
> 
> Interestingly, after a successful s2idle cycle, the CPU boosts
> normally even though the CPB disable bits and individual boost
> attributes remain unchanged.
> 
> When booting with amd_pstate=disable and using acpi-cpufreq,
> all 16 CPB disable bits read zero and boost works immediately.
> 
> Suspend/resume investigation
> ----------------------------
> 
> I also tested the kernel power management debug stages using
> /sys/power/pm_test with s2idle selected.
> 
> Results:
> 
> Test                                Bzy_MHz
> -------------------------------------------
> Fresh boot                             1899
> pm_test freezer                        1904
> pm_test devices                        1729
> pm_test platform                       1897
> Actual freeze/resume                   4029
> 
> For the actual suspend test, I used:
> 
>    echo none | sudo tee /sys/power/pm_test
>    echo freeze | sudo tee /sys/power/state
> 
> This bypasses the normal systemd sleep hooks.
> 
> After resuming:
> 
>    cat /sys/power/suspend_stats/last_hw_sleep
> 
> Returned 21733520 microseconds.
> 
> During the simulated platform test, the kernel logged:
> 
>    amd_pmc AMDI0005:00: Last suspend didn't reach deepest state
> 
> A short RTC-triggered suspend that failed to reach hardware sleep
> also failed to restore boost.
> 
> This suggests that the recovery is associated with actual hardware
> sleep entry or exit, rather than simply executing device driver
> suspend/resume callbacks.
> 
> Additional observations
> -----------------------
> 
> - Switching between active and passive modes at runtime does not
>    restore boost.
> - Booting directly into guided mode does not resolve the issue.
> - Both kernel 6.8 and 7.0 exhibit the same behavior.
> - The problem occurs at normal CPU temperatures as well.
> - No direct writes to CPU MSRs were performed.
> 
> Questions
> ---------
> 
> Could amd_pstate_init_boost_support() be interpreting an inconsistent
> initial HWCR CPB disable state as a lack of boost support on the
> secondary logical CPUs?
> 
> Is there a reason why acpi-cpufreq appears to synchronize the CPB
> state successfully across all CPUs while amd-pstate does not?
> 
> I'm also curious why a successful S0i3 transition restores normal
> boost behavior without changing the observed HWCR CPB disable bits.
> 
> I would prefer to continue using amd-pstate-epp for its finer-grained
> performance and energy management capabilities.
> 
> I'm happy to collect additional traces, test a mainline kernel,
> provide register dumps or test proposed patches.
> 
> Please let me know what additional diagnostics would be useful.
> 
> Thanks,
> Sergei

Hi Sergei,

It seems to me that your system boots with an unsynchronized CPB.

Can you please reproduce on an unpatched mainline kernel?

There are binaries available here:

https://kernel.ubuntu.com/mainline/v7.4/

You may need to turn off UEFI secure boot if you have it enabled.

I'm going to post a patch for you to test after you confirm that 7.4 can 
still reproduce it.  You'll be on CC and then can test if that fixes it.

Thanks,
