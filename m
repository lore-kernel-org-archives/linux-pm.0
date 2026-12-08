Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728967;
	b=iZjolyOGaf7/EEedL2caZ4v7z8lA3lMOM+U+/WReVUqyyxaUnM1cFZgtfiGWCVePZFed
	 kamJhTwUjmkp8iWu3HA/phqnIIx2Jz47TgLt7PA+m27CT+1ViKFouMC/qqlXLz2GtHTmO
	 F2yQwUHWVuW3iIX6FuhsRZ7sgDKLuxkXG8OKaOcf9lcD13t3WYE7wPB17TKi48KrHQ0Tp
	 +f/ERMM59tVPN9iVrcHp8M2scz+EHXX84rTTU0xPlzfjj0VW2F6Ip6vcNXpVn5EqorSgw
	 l/HAvKJtMxthIqWLs7Iq/c8WGhUheD8R2HkHb4UFEsmRwC0gnKpB2ZATlOnyZEsoN4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728967;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:From:Content-Language:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+Kg+iQtt4LlsQyVHqT2G2JOV3XiAWmMWQaCe+WzPaj8=;
	b=M80War1bNwOILi8L6zwBWyHTIAcxxmiJUvrD8JJakypHoHRtNazt1b3tyevXJfQ+gdZi
	 PSlQZFT0DUS/a6ie05VOXta/FKAZet7PkXDo+XL3LfR8ulpEwM8QrDu0dXQx7aMZt79Av
	 PVtADZveLZkZhehkBqMsmm4G7R0iNj7GmDCL87IwvaVXG1riWyF/BPVMj7T3npkltszq7
	 hS1AvPD3FVJnYD3X9LQ4spevqwA2naLCMZhUN5nrOwi5Yez+jkDizScYQTa26zT6GQlpJ
	 5dcg7eoZbjFOM/4xYH1ERNlipFRRkMRq2OtGe55z1kKEN2svQMcAYM64wXrPaus9YrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Z1dwcyYb;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA0EA606A31D;
	Tue,  8 Dec 2026 11:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA0EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Z1dwcyYb
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DF058143D;
	Tue,  8 Dec 2026 03:22:42 -0800 (PST)
Received: from [10.0.130.226] (e127648.arm.com [10.0.130.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CF4C03F86F;
	Tue,  8 Dec 2026 03:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796728965; bh=ZCe34NKR3FpsTkDmdGJTtM0TI3MfWYlSXraU3q3I58M=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=Z1dwcyYbWs2OG3MlAXwhFKe0Ezq5WH1gj0rjXHjoy27eZz+jrxgUICO5cJcQ1Gexw
	 62ipuHr84fpcBrzutHwPwCw9Pf2jULv7YT3wWM1o0gENFh2HF2Mz3PjEM5ifEEG/g5
	 w3aQJUdC30ipUmB2R2/TA3YV0OvjTOcfC5tbfTXc=
Message-ID: <71fa5d02-d10d-418a-9125-14ddddf26e7e@arm.com>
Date: Tue, 8 Dec 2026 11:22:42 +0000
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
Subject: Re: [PATCH RESEND] cpuidle: Allow a terminator after a full-length
 state name
To: Anggara Putra <anggaraputra87.ap@gmail.com>, linux-pm@vger.kernel.org,
 linux-hardening@vger.kernel.org, "Rafael J. Wysocki" <rafael@kernel.org>
References: <CALo22m2iYci=gT-f6FcitM5T8OBTLfoWJhPdUe=2SyLNPxU5RQ@mail.gmail.com>
 <CALo22m32sc656u-bjJNvavw1QaPNY_=v-BRS27PB1QnwF_f+8Q@mail.gmail.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <CALo22m32sc656u-bjJNvavw1QaPNY_=v-BRS27PB1QnwF_f+8Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/6/26 13:21, Anggara Putra wrote:
> On Armada XP, "MV CPU DEEP IDLE" fills all 16 bytes of the idle
> state name. The description follows it in struct cpuidle_state,
> and the sysfs name attribute formats the name with %s.
> 
> Give the name room for its own terminating NUL so that the
> attribute prints only the state name.
> 
> OpenAI Codex assisted with the patch, commit message, and local tests
> using the public KSPP compiler diagnostics.
> 
> Fixes: b858fbc19197 ("cpuidle: mvebu: Add initial CPU idle support for
> Armada 370/XP SoC")
> Link: https://github.com/KSPP/linux/issues/375
> Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
> ---
> The mvebu-v7 driver and cpuidle sysfs object built for ARM.
> In the rebuilt Armada XP driver object, the 16-byte state name
> and its terminating NUL precede the separate description.
> The idle-state attribute was not read on Armada XP hardware.
> 
>  include/linux/cpuidle.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/cpuidle.h b/include/linux/cpuidle.h
> index a248534..a0f0fea 100644
> --- a/include/linux/cpuidle.h
> +++ b/include/linux/cpuidle.h
> @@ -47,7 +47,7 @@ struct cpuidle_state_usage {
>  };
> 
>  struct cpuidle_state {
> -	char		name[CPUIDLE_NAME_LEN];
> +	char		name[CPUIDLE_NAME_LEN + 1];
>  	char		desc[CPUIDLE_DESC_LEN];
> 
>  	s64		exit_latency_ns;
> 

This is a bit inconsistent, I don't think shortening the mvebu-v7
idle state name is going to cause issues? In any case we expect
a visible userspace behavior change, given that currently we print
name+desc on sysfs read because of the lack of NUL-terminator?
