Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283828;
	b=ix33U9o2uhM5Gurlaw0eZ/sf9XqjkOb/nFtXXLJG+nstn8g553fJTGam8IDy1MqsreN8
	 ALlsk9QHO/SLK4VUg/d6uVVYhYVBm1HIim1QwvND08kay8qT+/SPPG7N9eqY5CkBlODlC
	 nqFfALAVwNdWhgRPQG5I7LOAXs+BSwIB054q/qkLY3UkMLI/8y+bCNSZdnY/Xt5Ag6zid
	 xoy0N//s5pXXMmrk5NL48ifOQ4XTOkVaJ0gzlCEjmj2D5aL12ZAJrENrXeYWdbmQUwah9
	 MuQqq6HO26Yah8qao0gQOW+dM390eHnyzsifuha3HLPkzaKJytKuw/cezYp0GOz5yHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283828;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=m+81tMMPg91QJFsXBewOp0nAZ9jl1cO9QLT8mF+wrHE=;
	b=QuqN6XB7n9ImMScH4oIWL5QET8zkI2Dnb2oxiNnIDAu04o83fMAVgzWn1AP9KTnl49ab
	 lOWPtalvYv6hTfxHSdLbrzx0hgjOdfRp59hRqUMLHYlsDgQoEBfwPa8pMFB7I01zOKjAH
	 QKCT37u86HSnLQQ/LbT3RjXnJiRrZAvQf9EB8dViUEObpG/sxExN1oVegfvfWgwu/vL7g
	 ZXiPp9X6YISTbBSp2ShBuqlYUGELn8J31f10xkmie12CPbyyFZPB+f2XfG5OiM1xK0GdU
	 SSqXqbCCXoTSmJ+X7Dd/5rGOMJ7ugDmUhU/gYfGpB6LTyPsekH7H09y5mf/r3b6CToQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0V6mueu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B3E606A31F
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 21:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0V6mueu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EB6E1F01564;
	Mon, 14 Dec 2026 21:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797283827;
	bh=m+81tMMPg91QJFsXBewOp0nAZ9jl1cO9QLT8mF+wrHE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=I0V6mueuJauLBEWRcEX4hQY+N8ypbEmSuQBKEy9qFoUbpd0pfn1GXm5ULHqerkCn6
	 QguoALM42MOu6bD92r7t76bewHSuvnqEAln3RnqKCYvnr4ZwA5OEtsr+odoXuMKPay
	 jsD0Ji5Ld71M1h4CPurX/9a/ve6CYGMqGCW8E1PZ7rXvjJC+lWrUSxm5ZbNpDiDEXJ
	 Ue21XgVeMO7NlK4uehIFkGWF+lX01xaDm4Sx0L8UDjPdNcI/E83zpZBWGMZjRKm02p
	 bB/L/9tpLAmbZCWoYcguvToY0ajosIpZh8N6AyfRiLfr50PjDtApR9Z2hFE9nKDWnk
	 6E1SYHD0z9Qrw==
Message-ID: <975f5984-8257-404f-83fb-df3c72879069@kernel.org>
Date: Mon, 14 Dec 2026 22:30:17 +0100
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
Subject: Re: [PATCH] hibernation: clear PG_reported before saving image
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, linux-mm@kvack.org,
 Andrea Arcangeli <aarcange@redhat.com>,
 Dan Williams <dan.j.williams@intel.com>, Dave Hansen
 <dave.hansen@intel.com>, Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
 Luiz Capitulino <lcapitulino@redhat.com>,
 Matthew Wilcox <willy@infradead.org>, Michal Hocko <mhocko@kernel.org>,
 Nitesh Narayan Lal <nitesh@redhat.com>, Oscar Salvador <osalvador@suse.de>,
 Pankaj Gupta <pagupta@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
 Wei Wang <wei.w.wang@intel.com>, Yang Zhang <yang.zhang.wz@gmail.com>,
 wei qi <weiqi4@huawei.com>, Len Brown <lenb@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Mel Gorman <mgorman@techsingularity.net>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexander Duyck <alexander.h.duyck@linux.intel.com>, linux-pm@vger.kernel.org
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
 <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
 <20261130155348-mutt-send-email-mst@kernel.org>
 <7b6ada93-5fc6-41d7-a6d5-afde4b0b550f@kernel.org>
 <20261214062615-mutt-send-email-mst@kernel.org>
 <edd4b732-9aef-4342-a2d7-53b76a7ec716@kernel.org>
 <20261214125230-mutt-send-email-mst@kernel.org>
 <632c8f66-d614-4f62-90fd-4563bf48c4fb@kernel.org>
 <93b8f781-b259-4fd2-a1e4-73d5367411d7@kernel.org>
 <20261214160746-mutt-send-email-mst@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214160746-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 22:21, Michael S. Tsirkin wrote:
> On Mon, Dec 14, 2026 at 08:55:27PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/14/26 20:39, David Hildenbrand (Arm) wrote:
>>>
>>> Let's fix it when somebody reports this as a real problem.
>>>
>>> NAK
>>
>> And just to clarify: primarily because I hate this fix and I don't have the
>> capacity to think of something that would be clean. It's just not worth it.
>>
>> PageReported is stuff for the page allocator to handle, not some random other
>> subsystems hacking around in page allocator metadata.
> 
> Oh I see. You think this can't be reproduced actually.
> Let's see if I can reproduce the issue.

I am sure it can. It's just that *nobody cares*.

An AI found it. Nobody cares.

We have more important work to do than this.

-- 
Cheers,

David
