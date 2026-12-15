Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352282;
	b=n55wSGohe7twktNPv9kANCz84prq4UkLoZjCCqpNGb8liPN1jg2eAUnOGOmbqARhbADM
	 6nL7fkThDfM+PuH8z6Xz6HsxQ9juzn1HpmdimsfQX8LM6Zn+mnb85HIJtxkhtiNCGw+RR
	 MtNkdC49qtfG2Qlw/YEpZW+aUcudRgfOE9ZZpskShf3IarghoISOS96WzpwgKPE+8sbKH
	 tUNu20vAvGy1qSjhBslXQT5bgPnis0iDK4rv7tzRtQSId2QNU2qt+tfF/ZjEvPcyRiDIY
	 9qCIhbOxSePB+T9qc0cmS9B/wQQj7PlRHeSXUy4I4uZhSf5u6fOkA9kllC4xZdjLqqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352282;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3ndGX8KcOvVC/th5IpZ+y8OPFhcmTLz8cJ2YjaKrHB0=;
	b=SNtx5YR5RVpSRuKnCYOwKespC1EUqG0a2R697S0I2h+29/WWoMqcGwUfnmD4fBzIV0jb
	 sWCKupZ2eLJdANYvD2WSCPXXX8L2C6X9BHMhKmu6JiysdeMXwehHdw9niCsi3b6HwP6qh
	 xqP3QHh4MDM0MB4KCZszPqFtxKiGCGr3WqTP/PQmBJOaFIOkTna3PxllCiM5CQOpORxFi
	 1dHQSol1VulWWYDTL9rkKnnGW4/n1lBdu6M8TJqy6dnLZII1JTNrmkpzekJKKOH33Uzlb
	 s5FJmvwJRnajFwweZ0mx1H9CQexPA7l0lWDdEvH2+So6TshQgqFuykydDhYCq/3cAgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ljh8S2b2;
	arc=none smtp.remote-ip=91.218.175.160
Received: from mta0.migadu.com (out-160.mta0.migadu.com [91.218.175.160])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D0C606A32C
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 16:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D0C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ljh8S2b2
X-Envelope-To: linux-pm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jLR1pwF1iSMr4UivKh6nYbWAYoyV8HrsFG7yZ0AXVbo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797352279; v=1; x=1797957079;
 b=ljh8S2b25RZOApNDBZ0nQhG4Gm7B0GqhnfyVmUnGTYiNF4affIDweugYbl7vByCSVUkBkdYk
 LJpQUR0HRkuqf+xu/1TKnJeA9sqbDugNglidT+ZET2RZ/yCScLA/pkv5UbK5IalSEAphnxYxlgt
 1i1+fOlYTy/rBbr9ikeaWNME=
X-Envelope-To: linux-pm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e17b357ba772c721;
	Tue, 15 Dec 2026 16:31:19 +0000
X-Mizu-Trace-ID: e17b357ba772c721
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 16:31:18 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
 Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>, Sebastian Reichel <sre@kernel.org>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org,
 Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
 Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
 Guenter Roeck <groeck@chromium.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Matti Vaittinen <mazziesaccount@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
 avaneesh.dwivedi@oss.qualcomm.com,
 Umang Chheda <umang.chheda@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>,
 kernel test robot <lkp@intel.com>, Francesco Valla <francesco@valla.it>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v17_0/6=5D_power?=
 =?US-ASCII?Q?=3A_reset=3A_Introduce_the_Pow?=
 =?US-ASCII?Q?er_State_Change_Reasons_Recording_=28PSCRR=29_framework?=
In-Reply-To: <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com>
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com> <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com> <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org> <ax-ygsVKYVAGFGU-@pengutronix.de> <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com> <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com>
Message-ID: <A776F6A6-30CA-48C3-A156-75C7D89EE810@linux.dev>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 15 December 2026 15:55:31 GMT, Daniel Lezcano
<daniel.lezcano@oss.qualcomm.com> wrote:
>
>
>Le 15/12/2026 à 16:24, Ulf Hansson a écrit :
>> On Mon, Dec 14, 2026 at 10:10 AM Oleksij Rempel
><o.rempel@pengutronix.de> wrote:
>>> 
>>> Hi Greg, Andrew,
>>> 
>>> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
>>>> On 5 November 2026 18:22:07 GMT, Faruque Ansari
>>>> <faruque.ansari@oss.qualcomm.com> wrote:
>>>>> Hi everyone,
>>>>> 
>>>>> I believe I took into account all the comments and got the different
>>>>> reviewed-by tags from the different maintainers for the changes
>touching
>>>>> the files out of the scope of the 'reset' area. Is it possible to
>consider
>>>>> this series for merging ?
>>>> 
>>>> This series looks sane enough to me. I recommend this for merging too.
>>>> 
>>>> Let's give akpm a try because he does loads of merging.
>>> 
>>> could you please merge the PSCRR series through your tree? I wrote it
>>> originally and asked Faruque to take it over, so neither of us has a
>>> tree for it.
>>> 
>>> The series spans several trees, which is why it has not landed in one.
>> 
>> I was expecting this to be routed via Sebastian's tree, any reasons
>> for not doing that?
>
>The series is posted since Oct 19th, Sebastian is unresponsive to the
>different pings from Nov 2nd and Nov 5th. He must be very busy.
>
>Bradley suggested to ask Andrew to pick the series as the changes touch
>different subsystems.

yeah, but he's seemingly busy too.. hmm..

>
>

--- Thanks!
